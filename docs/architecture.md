# Architecture

The repository is split into hardware, firmware, operating-system integration,
host tools, and an emulator-oriented software model.

## Major Subsystems

| Subsystem | Path | Purpose |
| --- | --- | --- |
| Machine model | `src/cpm_computer/` | Typed classes for memory, bus, devices, CPU shell, and system composition. |
| Hardware notes | `hardware/` and `docs/` | Board-level structure, I/O map, memory map, and bring-up procedure. |
| Firmware | `firmware/` | ROM monitor and boot code. |
| CP/M port | `cpm/` | BIOS skeleton and operating-system integration notes. |
| Examples | `examples/` | Small CP/M transient programs. |
| Tools | `tools/` | Host-side disk and image utilities. |

## Class Layout

| Class | Module | Role |
| --- | --- | --- |
| `MachineConfig` | `cpm_computer.config` | Top-level machine settings. |
| `Memory` | `cpm_computer.memory` | Read/write byte-addressed RAM. |
| `BankedRomMemory` | `cpm_computer.memory` | RAM with reset ROM overlay. |
| `Bus` | `cpm_computer.bus` | Connects memory and I/O devices. |
| `Device` | `cpm_computer.devices.base` | Base class for I/O devices. |
| `UartDevice` | `cpm_computer.devices.uart` | Serial console device. |
| `DiskController` | `cpm_computer.devices.disk` | CP/M-sector disk controller. |
| `Intel8080` | `cpm_computer.cpu.intel8080` | CPU execution shell. |
| `CpmComputer` | `cpm_computer.system` | Assembles all modules into a complete machine. |

## Type Layout

The `types.py` module defines small value types for `Byte`, `Word`, `Address`,
and `Port`. It also defines enums for CPU kind, reset mode, and disk commands.
