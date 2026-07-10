# CP/M Integration

`bios.asm` is a hardware-facing BIOS skeleton for a CP/M 2.2-style port. It is
not a complete CP/M distribution and does not include CCP or BDOS binaries.

To finish the port:

1. Replace I/O port constants with your hardware values.
2. Fill in disk translation tables for your disk geometry.
3. Assemble the BIOS at the correct top-of-memory address.
4. Combine it with a CP/M CCP/BDOS image that you are allowed to use.
5. Generate boot tracks for your disk image.

The BIOS entry order follows the standard CP/M jump table shape so it can be
adapted to common CP/M generation workflows.
