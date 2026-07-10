# I/O Map

| Port | Symbol | Owner | Purpose |
| --- | --- | --- | --- |
| `00h` | `UART_DATA` | Console | Read/write serial byte. |
| `01h` | `UART_STATUS` | Console | Read readiness flags. |
| `10h` | `DISK_CMD` | Disk | Execute read/write command. |
| `11h` | `DISK_TRACK` | Disk | Select track. |
| `12h` | `DISK_SECTOR` | Disk | Select 1-based sector. |
| `13h` | `DISK_DMA_LO` | Disk | Set DMA low byte. |
| `14h` | `DISK_DMA_HI` | Disk | Set DMA high byte. |
| `15h` | `DISK_STATUS` | Disk | Read operation status. |
| `1Fh` | `ROM_DISABLE` | Memory | Disable boot ROM overlay. |
