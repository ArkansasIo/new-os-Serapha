# CPU Card

The CPU card hosts the 8080-compatible or Z80 processor, clock source, reset
conditioning, and basic bus buffering.

Keep the reset vector mapped to ROM at `0000h`. The ROM can be disabled after
boot so CP/M sees RAM at low memory.
