# Boot Sources

Boot sources are small pieces of machine code intended to run before CP/M is
resident.

- `rom-entry.asm` - reset entry point and hardware initialization order.
- `load-system.asm` - reserved-track loading sketch.
- `handoff.asm` - ROM-disable and jump-to-RAM sequence.
