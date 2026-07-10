# Hardware Design

This project assumes a compact CP/M-compatible computer with enough hardware to
boot, print to a serial console, and read/write block storage.

## Core Parts

| Part | Default | Notes |
| --- | --- | --- |
| CPU | Z80 or 8080 compatible | Z80 is easier to source and clock. |
| RAM | 64 KiB | CP/M works best with RAM from `0000h` upward after boot. |
| ROM | 8 KiB | Mapped at reset, then disabled or banked out. |
| UART | 8251-like | Any byte-oriented serial device can be adapted. |
| Storage | IDE, SD, CF, or emulator disk | Expose 128-byte logical sectors to BIOS. |

## Suggested I/O Ports

| Port | Name | Direction | Purpose |
| --- | --- | --- | --- |
| `00h` | UART_DATA | R/W | Console data byte. |
| `01h` | UART_STATUS | R | Bit 0 = RX ready, bit 1 = TX ready. |
| `10h` | DISK_CMD | W | Disk command register. |
| `11h` | DISK_TRACK | W | Selected track. |
| `12h` | DISK_SECTOR | W | Selected sector. |
| `13h` | DISK_DMA_LO | W | DMA address low byte. |
| `14h` | DISK_DMA_HI | W | DMA address high byte. |
| `15h` | DISK_STATUS | R | Disk status, zero means success. |
| `1Fh` | ROM_DISABLE | W | Any write disables boot ROM. |

These ports are placeholders. Change `firmware/monitor.asm` and `cpm/bios.asm`
to match your actual board or emulator.

## Clocking

A 2 MHz to 4 MHz clock is enough for a traditional CP/M system. If you use a
Z80, keep wait states and peripheral timing in mind when connecting slower ROM,
RAM, or discrete I/O.

## Reset Flow

1. CPU starts at `0000h` with ROM visible.
2. ROM initializes stack and console.
3. ROM can run diagnostics or load the CP/M boot sectors.
4. ROM copies or jumps to the loaded boot code.
5. ROM is disabled so RAM occupies low memory.
