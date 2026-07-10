; Keyboard shim built on the UART console.

KEY_AVAILABLE:
            JMP UART_STAT

KEY_GET:    JMP UART_GETC

KEY_WAIT_ESC:
            CALL KEY_GET
            CPI ESC
            JNZ KEY_WAIT_ESC
            RET
