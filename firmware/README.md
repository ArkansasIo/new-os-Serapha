# Firmware

`monitor.asm` is a small 8080-compatible ROM monitor. It is meant for early
hardware testing before CP/M boots.

Expected features:

- Initialize stack.
- Print a serial banner.
- Echo received characters.
- Provide simple hooks for memory and disk tests.

The file uses simple 8080 mnemonics. Most 8080 and Z80 assemblers can assemble
it with minor syntax adjustments.
