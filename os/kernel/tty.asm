; TTY service layer.

CPMX_TTY_INIT:
            XRA A
            RET

CPMX_TTY_WRITE:
            ; DE = BDOS string.
            CALL BDOS_PRINT_STRING
            RET

CPMX_TTY_READ:
            JMP CON_GETC

CPMX_TTY_CLEAR:
            LXI D,CPMX_TTY_CLEAR_TEXT
            CALL BDOS_PRINT_STRING
            RET

CPMX_TTY_CLEAR_TEXT:
            DB ESC,'[2J',ESC,'[H','$'
