; Memory dump helper.
; In: HL = start address, B = line count.

MON_DUMP:   MOV A,B
            ORA A
            RZ
            PUSH B
            PUSH H
            CALL MON_PRINT_ADDR
            MVI C,10H
MD_BYTES:   MOV A,M
            CALL BYTE_HEX
            MOV A,SPACE
            CALL UART_PUTC
            MOV A,D
            CALL UART_PUTC
            MOV A,E
            CALL UART_PUTC
            INX H
            DCR C
            JNZ MD_BYTES
            CALL UART_CRLF
            POP H
            LXI D,0010H
            DAD D
            POP B
            DCR B
            JMP MON_DUMP

MON_PRINT_ADDR:
            MOV A,H
            CALL BYTE_HEX
            MOV A,D
            CALL UART_PUTC
            MOV A,E
            CALL UART_PUTC
            MOV A,L
            CALL BYTE_HEX
            MOV A,D
            CALL UART_PUTC
            MOV A,E
            CALL UART_PUTC
            MVI A,':'
            CALL UART_PUTC
            RET
