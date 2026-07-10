; Common startup code for ROM or bare-metal programs.

STARTUP:    LXI SP,STACK_TOP
            RET

HALT_LOOP:  HLT
            JMP HALT_LOOP

JUMP_HL:    PCHL
