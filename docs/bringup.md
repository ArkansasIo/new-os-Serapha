# Bring-Up Checklist

Use this sequence when moving from an emulator to real hardware.

1. Verify reset vector fetches from ROM address `0000h`.
2. Confirm RAM writes and reads at several pages.
3. Confirm UART transmit by printing the monitor banner.
4. Confirm UART receive by echoing typed characters.
5. Confirm ROM disable leaves RAM visible at `0000h`.
6. Confirm disk command/status ports respond.
7. Read one 128-byte sector into a safe RAM buffer.
8. Write and read back a test sector on a scratch disk image.
9. Port the BIOS console functions.
10. Port the BIOS disk select, track, sector, DMA, read, and write functions.

Do not test write commands on a disk image that contains your only copy of a
CP/M system.
