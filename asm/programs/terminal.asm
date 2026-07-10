; Tiny CP/M console loop using BDOS direct console I/O.

            ORG 0100H

TERM_START: LXI D,TERM_MSG
            CALL BDOS_PRINT_STRING
TERM_LOOP:  MVI C,BDOS_DIRECT_IO
            MVI E,0FFH
            CALL BDOS
            ORA A
            JZ TERM_LOOP
            CPI CTRL_C
            JZ TERM_EXIT
            MOV E,A
            MVI C,BDOS_CONOUT
            CALL BDOS
            JMP TERM_LOOP
TERM_EXIT:  JMP BDOS_EXIT_PROGRAM

TERM_MSG:   DB 'TERMINAL MODE - CTRL-C TO EXIT',CR,LF,'$'

            END TERM_START
