# Memory Card

Default memory structure:

- 64 KiB static RAM.
- 8 KiB boot ROM overlay at `0000h`.
- Write-only ROM-disable latch at I/O port `1Fh`.

The ROM overlay must not permanently hide CP/M low memory after boot.
