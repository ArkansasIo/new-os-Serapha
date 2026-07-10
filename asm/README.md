# Assembly Source Tree

This folder contains reusable 8080-compatible assembly modules for the CP/M
computer.

## Layout

- `include/` - constants, macros, memory map, and hardware port definitions.
- `lib/` - reusable string, memory, math, and conversion routines.
- `drivers/` - UART, disk, timer, and ROM-bank routines.
- `runtime/` - startup, stack, vectors, and BDOS helper routines.
- `monitor/` - monitor commands and command parser pieces.
- `programs/` - standalone CP/M `.COM` style programs.

Most files are written as includeable modules. Exact include syntax varies by
assembler, so each file avoids assembler-specific features where practical.
