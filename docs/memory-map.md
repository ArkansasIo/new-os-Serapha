# Memory Map

The target machine uses a conventional 64 KiB address space.

## During Reset

| Address Range | Device | Purpose |
| --- | --- | --- |
| `0000h-1FFFh` | ROM | Boot monitor. |
| `2000h-EFFFh` | RAM | Work area and test memory. |
| `F000h-FFFFh` | RAM | Stack and monitor buffers. |

## After Boot ROM Is Disabled

| Address Range | Device | Purpose |
| --- | --- | --- |
| `0000h-00FFh` | RAM | CP/M vectors and low memory. |
| `0100h-BFFFh` | RAM | Transient Program Area. |
| `C000h-DFFFh` | RAM | CP/M CCP and BDOS, size depends on image. |
| `E000h-FFFFh` | RAM | BIOS and buffers. |

Exact CCP/BDOS/BIOS locations depend on the CP/M build size. The BIOS skeleton
uses labels instead of hard-coded final addresses so it can be relocated by your
assembler or CP/M generation tools.
