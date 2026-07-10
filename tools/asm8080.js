#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const regs = { B: 0, C: 1, D: 2, E: 3, H: 4, L: 5, M: 6, A: 7 };
const rp = { B: 0, D: 1, H: 2, SP: 3 };
const rpPsw = { B: 0, D: 1, H: 2, PSW: 3 };
const condRet = { RNZ: 0xc0, RZ: 0xc8, RNC: 0xd0, RC: 0xd8, RPO: 0xe0, RPE: 0xe8, RP: 0xf0, RM: 0xf8 };
const condJmp = { JNZ: 0xc2, JZ: 0xca, JNC: 0xd2, JC: 0xda, JPO: 0xe2, JPE: 0xea, JP: 0xf2, JM: 0xfa };
const condCall = { CNZ: 0xc4, CZ: 0xcc, CNC: 0xd4, CC: 0xdc, CPO: 0xe4, CPE: 0xec, CP: 0xf4, CM: 0xfc };
const single = {
  NOP: 0x00, RLC: 0x07, RRC: 0x0f, RAL: 0x17, RAR: 0x1f, DAA: 0x27, CMA: 0x2f,
  STC: 0x37, CMC: 0x3f, HLT: 0x76, RET: 0xc9, PCHL: 0xe9, XCHG: 0xeb, DI: 0xf3,
  EI: 0xfb, XTHL: 0xe3, SPHL: 0xf9,
};

function stripComment(line) {
  let quote = false;
  for (let i = 0; i < line.length; i++) {
    const ch = line[i];
    if (ch === "'") quote = !quote;
    if (ch === ";" && !quote) return line.slice(0, i);
  }
  return line;
}

function splitCsv(text) {
  const out = [];
  let cur = "";
  let quote = false;
  for (const ch of text) {
    if (ch === "'") quote = !quote;
    if (ch === "," && !quote) {
      out.push(cur.trim());
      cur = "";
    } else {
      cur += ch;
    }
  }
  if (cur.trim() || text.endsWith(",")) out.push(cur.trim());
  return out;
}

function parseLines(source) {
  return source.split(/\r?\n/).map((raw, index) => {
    let line = stripComment(raw).trim();
    if (!line) return { index, raw, label: null, op: null, args: [] };
    let label = null;
    const colon = line.match(/^([A-Za-z_.$?][\w.$?]*):\s*(.*)$/);
    if (colon) {
      label = colon[1].toUpperCase();
      line = colon[2].trim();
    }
    if (!line) return { index, raw, label, op: null, args: [] };
    const parts = line.split(/\s+/, 2);
    let op = parts[0].toUpperCase();
    let rest = line.slice(parts[0].length).trim();
    if (!label && rest.toUpperCase().startsWith("EQU ")) {
      label = op;
      op = "EQU";
      rest = rest.slice(3).trim();
    }
    return { index, raw, label, op, args: rest ? splitCsv(rest) : [] };
  });
}

function charLiteral(token) {
  if (/^'.*'$/.test(token)) {
    const body = token.slice(1, -1);
    if (body.length === 1) return body.charCodeAt(0);
  }
  return null;
}

function evalExpr(expr, symbols) {
  let text = expr.trim();
  if (!text) return 0;
  const ch = charLiteral(text);
  if (ch !== null) return ch;
  text = text.replace(/\b([0-9A-Fa-f]+)H\b/g, (_, n) => `0x${n}`);
  text = text.replace(/\b([01]+)B\b/g, (_, n) => `0b${n}`);
  text = text.replace(/\b([0-9]+)D\b/g, (_, n) => n);
  text = text.replace(/\b[A-Za-z_.$?][\w.$?]*\b/g, (name) => {
    const upper = name.toUpperCase();
    if (Object.prototype.hasOwnProperty.call(symbols, upper)) return String(symbols[upper]);
    if (Object.prototype.hasOwnProperty.call(regs, upper)) return String(regs[upper]);
    throw new Error(`unknown symbol ${name}`);
  });
  if (!/^[0-9xXa-fA-FbB+\-*/() <>&|^~]+$/.test(text)) throw new Error(`bad expression ${expr}`);
  return Function(`"use strict"; return (${text});`)() & 0xffff;
}

function dataBytes(args, symbols, width) {
  const out = [];
  for (const arg of args) {
    if (/^'.*'$/.test(arg) && arg.slice(1, -1).length > 1 && width === 1) {
      for (const ch of arg.slice(1, -1)) out.push(ch.charCodeAt(0) & 0xff);
    } else {
      const value = evalExpr(arg, symbols);
      out.push(value & 0xff);
      if (width === 2) out.push((value >> 8) & 0xff);
    }
  }
  return out;
}

function sizeOf(stmt) {
  if (!stmt.op) return 0;
  const op = stmt.op;
  if (["EQU", "END"].includes(op)) return 0;
  if (op === "ORG") return 0;
  if (op === "DB") return stmt.args.reduce((n, a) => n + ((/^'.*'$/.test(a) && a.slice(1, -1).length > 1) ? a.slice(1, -1).length : 1), 0);
  if (op === "DW") return stmt.args.length * 2;
  if (op === "DS") return null;
  if (single[op] !== undefined || condRet[op] !== undefined) return 1;
  if (["MVI", "ADI", "ACI", "SUI", "SBI", "ANI", "XRI", "ORI", "CPI", "IN", "OUT", "RST"].includes(op)) return 2;
  if (["LXI", "JMP", "CALL", "STA", "LDA", "SHLD", "LHLD"].includes(op) || condJmp[op] !== undefined || condCall[op] !== undefined) return 3;
  if (["MOV", "ADD", "ADC", "SUB", "SBB", "ANA", "XRA", "ORA", "CMP", "INR", "DCR", "INX", "DCX", "DAD", "PUSH", "POP", "STAX", "LDAX"].includes(op)) return 1;
  throw new Error(`unsupported opcode ${op}`);
}

function firstPass(lines) {
  const symbols = {};
  let pc = 0;
  for (const stmt of lines) {
    if (stmt.op === "EQU") {
      if (!stmt.label) throw new Error(`line ${stmt.index + 1}: EQU without label`);
      symbols[stmt.label] = evalExpr(stmt.args.join(","), symbols);
      continue;
    }
    if (stmt.label) symbols[stmt.label] = pc;
    if (!stmt.op) continue;
    if (stmt.op === "ORG") {
      pc = evalExpr(stmt.args[0], symbols);
      continue;
    }
    if (stmt.op === "END") break;
    if (stmt.op === "DS") {
      pc += evalExpr(stmt.args[0], symbols);
      continue;
    }
    pc += sizeOf(stmt);
  }
  return symbols;
}

function emitInstruction(op, args, symbols) {
  const r = (name) => {
    const key = name.trim().toUpperCase();
    if (regs[key] === undefined) throw new Error(`bad register ${name}`);
    return regs[key];
  };
  const pair = (name) => {
    const key = name.trim().toUpperCase();
    if (rp[key] === undefined) throw new Error(`bad register pair ${name}`);
    return rp[key];
  };
  const word = (value) => [value & 0xff, (value >> 8) & 0xff];
  if (single[op] !== undefined) return [single[op]];
  if (condRet[op] !== undefined) return [condRet[op]];
  if (condJmp[op] !== undefined) return [condJmp[op], ...word(evalExpr(args[0], symbols))];
  if (condCall[op] !== undefined) return [condCall[op], ...word(evalExpr(args[0], symbols))];
  if (op === "MOV") return [0x40 + r(args[0]) * 8 + r(args[1])];
  if (op === "MVI") return [0x06 + r(args[0]) * 8, evalExpr(args[1], symbols) & 0xff];
  if (op === "LXI") return [0x01 + pair(args[0]) * 0x10, ...word(evalExpr(args[1], symbols))];
  if (op === "INR") return [0x04 + r(args[0]) * 8];
  if (op === "DCR") return [0x05 + r(args[0]) * 8];
  if (op === "INX") return [0x03 + pair(args[0]) * 0x10];
  if (op === "DCX") return [0x0b + pair(args[0]) * 0x10];
  if (op === "DAD") return [0x09 + pair(args[0]) * 0x10];
  if (op === "PUSH") return [0xc5 + rpPsw[args[0].trim().toUpperCase()] * 0x10];
  if (op === "POP") return [0xc1 + rpPsw[args[0].trim().toUpperCase()] * 0x10];
  if (op === "STAX") return [0x02 + pair(args[0]) * 0x10];
  if (op === "LDAX") return [0x0a + pair(args[0]) * 0x10];
  const alu = { ADD: 0x80, ADC: 0x88, SUB: 0x90, SBB: 0x98, ANA: 0xa0, XRA: 0xa8, ORA: 0xb0, CMP: 0xb8 };
  if (alu[op] !== undefined) return [alu[op] + r(args[0])];
  const imm = { ADI: 0xc6, ACI: 0xce, SUI: 0xd6, SBI: 0xde, ANI: 0xe6, XRI: 0xee, ORI: 0xf6, CPI: 0xfe };
  if (imm[op] !== undefined) return [imm[op], evalExpr(args[0], symbols) & 0xff];
  if (op === "JMP") return [0xc3, ...word(evalExpr(args[0], symbols))];
  if (op === "CALL") return [0xcd, ...word(evalExpr(args[0], symbols))];
  if (op === "STA") return [0x32, ...word(evalExpr(args[0], symbols))];
  if (op === "LDA") return [0x3a, ...word(evalExpr(args[0], symbols))];
  if (op === "SHLD") return [0x22, ...word(evalExpr(args[0], symbols))];
  if (op === "LHLD") return [0x2a, ...word(evalExpr(args[0], symbols))];
  if (op === "IN") return [0xdb, evalExpr(args[0], symbols) & 0xff];
  if (op === "OUT") return [0xd3, evalExpr(args[0], symbols) & 0xff];
  if (op === "RST") return [0xc7 + (evalExpr(args[0], symbols) & 7) * 8];
  throw new Error(`unsupported opcode ${op}`);
}

function assemble(source) {
  const lines = parseLines(source);
  const symbols = firstPass(lines);
  const chunks = [];
  let pc = 0;
  let min = null;
  let max = 0;
  for (const stmt of lines) {
    if (!stmt.op || stmt.op === "EQU") continue;
    if (stmt.op === "ORG") {
      pc = evalExpr(stmt.args[0], symbols);
      if (min === null) min = pc;
      continue;
    }
    if (stmt.op === "END") break;
    let bytes;
    if (stmt.op === "DB") bytes = dataBytes(stmt.args, symbols, 1);
    else if (stmt.op === "DW") bytes = dataBytes(stmt.args, symbols, 2);
    else if (stmt.op === "DS") bytes = Array(evalExpr(stmt.args[0], symbols)).fill(0);
    else bytes = emitInstruction(stmt.op, stmt.args, symbols);
    chunks.push({ pc, bytes });
    if (min === null || pc < min) min = pc;
    pc += bytes.length;
    if (pc > max) max = pc;
  }
  min = min ?? 0;
  const image = Buffer.alloc(max - min, 0);
  for (const chunk of chunks) Buffer.from(chunk.bytes).copy(image, chunk.pc - min);
  return { image, symbols, base: min, end: max };
}

function main() {
  const [input, output] = process.argv.slice(2);
  if (!input || !output) {
    console.error("usage: node tools/asm8080.js input.asm output.bin");
    return 2;
  }
  try {
    const result = assemble(fs.readFileSync(input, "utf8"));
    fs.mkdirSync(path.dirname(output), { recursive: true });
    fs.writeFileSync(output, result.image);
    console.log(`${input} -> ${output} (${result.image.length} bytes, base ${result.base.toString(16).toUpperCase()}h)`);
    return 0;
  } catch (error) {
    console.error(`${input}: ${error.message}`);
    return 1;
  }
}

if (require.main === module) process.exitCode = main();
