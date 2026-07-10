; CP/M console helpers through BDOS.
; Requires cpm.inc and ascii.inc.

CON_PRINT:  MVI C,BDOS_PRINT
            CALL BDOS
            RET

CON_PUTC:   MOV E,A
            MVI C,BDOS_CONOUT
            CALL BDOS
            RET

CON_GETC:   MVI C,BDOS_CONIN
            CALL BDOS
            RET

CON_CRLF:   MVI A,CR
            CALL CON_PUTC
            MVI A,LF
            CALL CON_PUTC
            RET
