; UART smoke test for ROM monitor builds.

TEST_UART:  LXI H,UART_TEST_MSG
            CALL UART_PUTS
            RET

UART_TEST_MSG:
            DB 'UART OK',CR,LF,0
