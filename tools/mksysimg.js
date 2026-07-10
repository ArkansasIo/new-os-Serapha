#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

function readJson(file) {
  return JSON.parse(fs.readFileSync(file, "utf8"));
}

function parseByte(value) {
  if (typeof value === "number") return value & 0xff;
  return Number.parseInt(String(value), 0) & 0xff;
}

function writePart(image, root, part, strict) {
  const partPath = path.resolve(root, part.path);
  if (!fs.existsSync(partPath)) {
    if (part.required || strict) {
      throw new Error(`missing component ${part.name}: ${part.path}`);
    }
    console.warn(`skip optional component ${part.name}: ${part.path}`);
    return;
  }
  const data = fs.readFileSync(partPath);
  const offset = part.offset ?? 0;
  if (offset < 0 || offset + data.length > image.length) {
    throw new Error(`component ${part.name} does not fit at offset ${offset}`);
  }
  data.copy(image, offset);
  console.log(`add ${part.name}: ${part.path} at ${offset} (${data.length} bytes)`);
}

function main() {
  const args = process.argv.slice(2);
  const manifestPath = args[0] || "cpm/system-layout.json";
  const outputPath = args[1] || "build/images/cpmx-system.dsk";
  const strict = args.includes("--strict");
  const root = process.cwd();
  const manifest = readJson(path.resolve(root, manifestPath));

  const tracks = manifest.tracks ?? 77;
  const sectors = manifest.sectors_per_track ?? 26;
  const sectorSize = manifest.sector_size ?? 128;
  const fill = parseByte(manifest.fill ?? 0xe5);
  const size = tracks * sectors * sectorSize;
  const image = Buffer.alloc(size, fill);

  for (const part of manifest.boot_tracks ?? []) writePart(image, root, part, true);
  for (const part of manifest.optional_legal_components ?? []) writePart(image, root, part, strict);

  fs.mkdirSync(path.dirname(path.resolve(root, outputPath)), { recursive: true });
  fs.writeFileSync(path.resolve(root, outputPath), image);
  console.log(`wrote ${outputPath} (${size} bytes)`);
}

main();
