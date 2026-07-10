; Monitor command dispatcher.
; Command byte is in A.

MON_DISPATCH:
            CALL TOUPPER
            CPI 'D'
            JZ MON_CMD_DUMP
            CPI 'G'
            JZ MON_CMD_GO
            CPI 'H'
            JZ MON_CMD_HELP
            CPI 'R'
            JZ MON_CMD_READ
            CPI 'W'
            JZ MON_CMD_WRITE
            MVI A,ERR
            RET

MON_CMD_HELP:
            LXI H,MON_HELP_TEXT
            CALL UART_PUTS
            XRA A
            RET

MON_CMD_DUMP:
            XRA A
            RET

MON_CMD_GO:
            XRA A
            RET

MON_CMD_READ:
            XRA A
            RET

MON_CMD_WRITE:
            XRA A
            RET

MON_HELP_TEXT:
            DB CR,LF
            DB 'D dump memory',CR,LF
            DB 'G go address',CR,LF
            DB 'R read sector',CR,LF
            DB 'W write sector',CR,LF,0
