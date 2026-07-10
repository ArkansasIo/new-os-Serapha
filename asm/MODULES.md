# Assembly Module Catalog

## Include Files

- `include/ports.inc` - I/O port assignments.
- `include/bits.inc` - bit masks and command values.
- `include/memory.inc` - memory layout constants.
- `include/cpm.inc` - CP/M BDOS constants.
- `include/ascii.inc` - ASCII control character constants.

## Libraries

- `lib/string.asm` - string length, compare, uppercase, whitespace skip.
- `lib/memory.asm` - memory set, copy, compare.
- `lib/hex.asm` - binary/ASCII hex conversion.
- `lib/math.asm` - small 16-bit and 8-bit arithmetic helpers.
- `lib/crc8.asm` - XOR checksum.
- `lib/console.asm` - CP/M console helpers.
- `lib/parse.asm` - hex byte and word parsing.
- `lib/table.asm` - table search and jump table dispatch.

## Drivers

- `drivers/uart.asm` - serial console.
- `drivers/disk.asm` - CP/M sector disk controller.
- `drivers/rombank.asm` - ROM disable routine.
- `drivers/timer.asm` - timer placeholders.
- `drivers/gpio.asm` - expansion GPIO placeholders.
- `drivers/keyboard.asm` - keyboard shim.
- `drivers/display.asm` - terminal display shim.

## Runtime

- `runtime/startup.asm` - bare-metal startup helpers.
- `runtime/bdos.asm` - CP/M BDOS wrappers.
- `runtime/vectors.asm` - reset/vector placeholders.
- `runtime/com-start.asm` - `.COM` program startup pattern.

## BIOS

- `bios/jump-table.asm` - standard CP/M BIOS entry table.
- `bios/console.asm` - console device functions.
- `bios/disk.asm` - disk device functions.
- `bios/tables.asm` - disk parameter tables.
- `bios/boot.asm` - cold and warm boot functions.
- `bios/workspace.asm` - BIOS variables and buffers.

## Monitor

- `monitor/full-monitor.asm` - composition file for monitor firmware.
- `monitor/commands.asm` - command dispatcher.
- `monitor/lineedit.asm` - editable serial line input.
- `monitor/dump.asm` - hex memory dump.
