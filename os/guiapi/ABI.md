# GUI ABI

The GUI API uses register-based calls.

| Register | Purpose |
| --- | --- |
| `C` | Service number. |
| `A` | Small argument or return status. |
| `DE` | String, layout, or record pointer. |
| `HL` | Buffer or result pointer. |

Return `A = 00h` for success. Non-zero values use CPMX error codes.
