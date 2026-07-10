; ROM reset entry.

            ORG 0000H

RESET:      LXI SP,STACK_TOP
            CALL UART_INIT
            CALL DISK_INIT
            LXI H,ROM_MSG
            CALL UART_PUTS
            RET

ROM_MSG:    DB CR,LF,'ROM READY',CR,LF,0

            END RESET
