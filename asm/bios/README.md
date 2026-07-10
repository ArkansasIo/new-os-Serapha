# Modular BIOS Sources

These files split the CP/M BIOS into smaller modules:

- `jump-table.asm` - standard CP/M BIOS jump table.
- `console.asm` - console, list, punch, and reader functions.
- `disk.asm` - disk select, track, sector, DMA, read, and write functions.
- `tables.asm` - disk parameter headers and disk parameter blocks.
- `boot.asm` - cold and warm boot entry points.
- `workspace.asm` - BIOS variables and buffers.

The existing `cpm/bios.asm` remains a single-file reference.
