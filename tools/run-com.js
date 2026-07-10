#!/usr/bin/env node
"use strict";

const fs = require("fs");

const programPath = process.argv[2];
const inputText = process.argv[3] ?? "A";

if (!programPath) {
  console.error("usage: node tools/run-com.js program.com [input-text]");
  process.exit(2);
}

const mem = Buffer.alloc(0x10000, 0);
const program = fs.readFileSync(programPath);
program.copy(mem, 0x0100);

const r = { a: 0, b: 0, c: 0, d: 0, e: 0, h: 0, l: 0, sp: 0xfffe, pc: 0x0100 };
let inputOffset = 0;
let output = "";
let halted = false;

function lo(value) {
  return value & 0xff;
}

function word(addr) {
  return mem[addr] | (mem[(addr + 1) & 0xffff] << 8);
}

function de() {
  return (r.d << 8) | r.e;
}

function push(value) {
  r.sp = (r.sp - 1) & 0xffff;
  mem[r.sp] = (value >> 8) & 0xff;
  r.sp = (r.sp - 1) & 0xffff;
  mem[r.sp] = value & 0xff;
}

function pop() {
  const value = mem[r.sp] | (mem[(r.sp + 1) & 0xffff] << 8);
  r.sp = (r.sp + 2) & 0xffff;
  return value;
}

function reg(index) {
  return ["b", "c", "d", "e", "h", "l", null, "a"][index];
}

function readReg(index) {
  if (index === 6) return mem[(r.h << 8) | r.l];
  return r[reg(index)];
}

function writeReg(index, value) {
  if (index === 6) mem[(r.h << 8) | r.l] = lo(value);
  else r[reg(index)] = lo(value);
}

function bdos() {
  switch (r.c) {
    case 0x00:
      halted = true;
      return;
    case 0x01:
      r.a = inputOffset < inputText.length ? inputText.charCodeAt(inputOffset++) & 0xff : 0x0d;
      return;
    case 0x02:
      output += String.fromCharCode(r.e);
      return;
    case 0x09: {
      let addr = de();
      while (mem[addr] !== 0x24) {
        output += String.fromCharCode(mem[addr]);
        addr = (addr + 1) & 0xffff;
      }
      return;
    }
    default:
      throw new Error(`unsupported BDOS function ${r.c.toString(16)}h`);
  }
}

function step() {
  const pc = r.pc;
  const op = mem[r.pc++];
  if (op === 0x00) return;
  if (op === 0x76) {
    halted = true;
    return;
  }
  if ((op & 0xc0) === 0x40 && op !== 0x76) {
    writeReg((op >> 3) & 7, readReg(op & 7));
    return;
  }
  if ((op & 0xc7) === 0x06) {
    writeReg((op >> 3) & 7, mem[r.pc++]);
    return;
  }
  if ((op & 0xcf) === 0x01) {
    const value = word(r.pc);
    r.pc = (r.pc + 2) & 0xffff;
    const pair = (op >> 4) & 3;
    if (pair === 0) [r.b, r.c] = [value >> 8, value & 0xff];
    else if (pair === 1) [r.d, r.e] = [value >> 8, value & 0xff];
    else if (pair === 2) [r.h, r.l] = [value >> 8, value & 0xff];
    else r.sp = value;
    return;
  }
  if (op === 0xcd) {
    const target = word(r.pc);
    r.pc = (r.pc + 2) & 0xffff;
    if (target === 0x0005) {
      bdos();
      return;
    }
    push(r.pc);
    r.pc = target;
    return;
  }
  if (op === 0xc9) {
    r.pc = pop();
    return;
  }
  if (op === 0xc3) {
    r.pc = word(r.pc);
    return;
  }
  throw new Error(`unsupported opcode ${op.toString(16).padStart(2, "0")}h at ${pc.toString(16).padStart(4, "0")}h`);
}

for (let steps = 0; !halted && steps < 100000; steps++) step();

process.stdout.write(output);
