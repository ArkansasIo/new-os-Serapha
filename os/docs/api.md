# CPMX API

| Service | Number | Purpose |
| --- | --- | --- |
| VERSION | `00h` | Return version string pointer in `HL`. |
| PRINT | `01h` | Print BDOS `$`-terminated string at `DE`. |
| READKEY | `02h` | Read one console key. |
| OPEN | `03h` | Open file placeholder. |
| CLOSE | `04h` | Close file placeholder. |
| READ | `05h` | Read file placeholder. |
| WRITE | `06h` | Write file placeholder. |
| ALLOC | `07h` | Allocate fixed memory block. |
| FREE | `08h` | Free fixed memory block placeholder. |
| GETCFG | `09h` | Read runtime config placeholder. |
| SETCFG | `0Ah` | Write runtime config placeholder. |
| EVENT | `0Bh` | Poll event queue. |

High-level service function constants are defined in
`os/api/service-functions.inc`, and their dispatcher is implemented in
`os/api/service-dispatch.asm`.
