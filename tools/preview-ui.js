#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const root = process.cwd();
const layoutName = process.argv[2] || "main";
const layoutPath = path.join(root, "os", "ui", "layouts", `${layoutName}.ui`);
const themePath = path.join(root, "os", "ui", "theme.cfg");

function parseKvLines(file) {
  const result = [];
  if (!fs.existsSync(file)) return result;
  for (const raw of fs.readFileSync(file, "utf8").split(/\r?\n/)) {
    const line = raw.trim();
    if (!line || line.startsWith("#")) continue;
    const [key, ...rest] = line.split(/\s+/);
    result.push({ key, value: rest.join(" ") });
  }
  return result;
}

function parseTheme(file) {
  const theme = {};
  if (!fs.existsSync(file)) return theme;
  for (const raw of fs.readFileSync(file, "utf8").split(/\r?\n/)) {
    const line = raw.trim();
    if (!line || line.startsWith("#")) continue;
    const index = line.indexOf("=");
    if (index > -1) theme[line.slice(0, index)] = line.slice(index + 1);
  }
  return theme;
}

function pad(text, width) {
  const value = String(text);
  return value.length >= width ? value.slice(0, width) : value + " ".repeat(width - value.length);
}

function border(width) {
  return `+${"-".repeat(width - 2)}+`;
}

function row(text, width) {
  return `| ${pad(text, width - 4)} |`;
}

const layout = parseKvLines(layoutPath);
const theme = parseTheme(themePath);
const width = 80;
const title = layout.find((line) => line.key === "title")?.value || "CPMX";
const menus = layout.filter((line) => line.key === "menu").map((line) => line.value).join("  ");
const fields = layout.filter((line) => ["field", "grid", "text", "button"].includes(line.key));
const status = layout.find((line) => line.key === "status")?.value || "Ready";

console.log(border(width));
console.log(row(`CPMX ${title}`, width));
console.log(border(width));
console.log(row(menus || "Files  Database  Spreadsheet  Settings  Help", width));
console.log(border(width));

if (fields.length === 0) {
  console.log(row("Files     Database     Spreadsheet     Settings", width));
  console.log(row("", width));
  console.log(row("Use hotkeys to open a screen. This is the host preview renderer.", width));
} else {
  for (const item of fields) console.log(row(`${item.key.toUpperCase()}  ${item.value}`, width));
}

while (process.stdout.rows && process.stdout.rows > 0 && process.stdout.cursorTo && false) {}
console.log(border(width));
console.log(row(`${status} | theme=${theme.theme || "mono"} | focus=${theme.focus || "inverse"}`, width));
console.log(border(width));
