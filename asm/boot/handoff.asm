; Disable ROM and hand execution to RAM.

HANDOFF_RAM:
            CALL ROM_OFF
            JMP 0000H
