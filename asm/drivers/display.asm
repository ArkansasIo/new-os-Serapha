; Text display shim built on the UART console.

DISPLAY_INIT:
            RET

DISPLAY_CLEAR:
            MVI A,ESC
            CALL UART_PUTC
            MVI A,'['
            CALL UART_PUTC
            MVI A,'2'
            CALL UART_PUTC
            MVI A,'J'
            CALL UART_PUTC
            RET

DISPLAY_HOME:
            MVI A,ESC
            CALL UART_PUTC
            MVI A,'['
            CALL UART_PUTC
            MVI A,'H'
            CALL UART_PUTC
            RET
