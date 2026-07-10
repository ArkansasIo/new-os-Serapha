# CP/M Computer Project

This repository contains a starter kit for building or emulating a small
8080/Z80 CP/M-style computer. It does not include Digital Research CP/M
system binaries. Instead, it provides the project structure, hardware notes,
ROM monitor source, BIOS skeleton, and tools you need to bring up a machine
that can host a legally obtained CP/M image.

## Layout

- `PROJECT.md` - repository-level index.
- `BUILD.md` - build command reference.
- `RUN.md` - run command reference.
- `docs/` - hardware, memory map, and bring-up notes.
- `asm/` - reusable 8080-compatible assembly includes, libraries, drivers, runtime, monitor, and programs.
- `os/` - CPMX operating environment scaffold with subkernel, menus, API, database, spreadsheet, UI, and settings.
- `firmware/` - ROM monitor source for early testing.
- `cpm/` - CP/M BIOS skeleton and integration notes.
- `examples/` - tiny 8080 assembly programs.
- `tools/` - host-side helper scripts.
- `src/cpm_computer/` - typed machine model, devices, CPU shell, and CLI.
- `configs/` - machine configuration files.
- `hardware/` - board-level folder structure and notes.
- `tests/` - unit tests for the host-side machine model.

## Target Machine

The default design is intentionally simple:

- CPU: Intel 8080 compatible or Z80.
- RAM: 64 KiB.
- ROM: 8 KiB boot ROM at reset, banked out after boot.
- Console: 8251-style UART or emulator equivalent.
- Storage: block device with 128-byte CP/M sectors.

## Quick Start

1. Read `docs/hardware.md` and `docs/memory-map.md`.
2. Assemble `firmware/monitor.asm` with your preferred 8080 assembler.
3. Load the ROM at address `0000h` in your emulator or burn it to ROM.
4. Use `tools/mkfs.py` to create a blank CP/M-sized disk image:

   ```powershell
   python tools/mkfs.py blank.dsk --tracks 77 --sectors 26 --sector-size 128
   ```

5. Port `cpm/bios.asm` to your exact hardware I/O ports.
6. Build a clean-room system image:

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-system-image.ps1
   ```

7. Build the project-owned binary package:

   ```powershell
   powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-my-binaries.ps1
   ```

## Host-Side Model

The Python package models the system as composable modules:

- `CpmComputer` wires the complete machine.
- `Bus` coordinates memory and I/O.
- `BankedRomMemory` models reset ROM overlay behavior.
- `UartDevice` models the serial console.
- `DiskController` models CP/M-style sector I/O.
- `Intel8080` is the CPU execution shell.

## Notes

CP/M itself is historically significant software with separate licensing and
distribution considerations. This repository gives you the machine-side files
needed to prepare a compatible target, but you must supply your own CP/M system
image from a source you are allowed to use.
