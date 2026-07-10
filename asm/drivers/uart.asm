; UART driver routines.
; Requires ports.inc, bits.inc.

UART_INIT:  RET

UART_STAT:  IN UART_STATUS
            ANI UART_RX_READY
            RZ
            MVI A,0FFH
            RET

UART_GETC:  IN UART_STATUS
            ANI UART_RX_READY
            JZ UART_GETC
            IN UART_DATA
            RET

UART_PUTC:  PUSH PSW
UP_WAIT:    IN UART_STATUS
            ANI UART_TX_READY
            JZ UP_WAIT
            POP PSW
            OUT UART_DATA
            RET

UART_PUTS:  MOV A,M
            ORA A
            RZ
            CALL UART_PUTC
            INX H
            JMP UART_PUTS

UART_CRLF:  MVI A,CR
            CALL UART_PUTC
            MVI A,LF
            CALL UART_PUTC
            RET
