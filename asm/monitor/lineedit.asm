; Simple line input editor.
; In: HL = buffer, B = max length
; Out: buffer contains zero-terminated text.

MON_READLINE:
            MVI C,00H
MRL_LOOP:   CALL UART_GETC
            CPI CR
            JZ MRL_DONE
            CPI BS
            JZ MRL_BS
            MOV D,A
            MOV A,C
            CMP B
            JNC MRL_LOOP
            MOV A,D
            MOV M,A
            INX H
            INR C
            CALL UART_PUTC
            JMP MRL_LOOP
MRL_BS:     MOV A,C
            ORA A
            JZ MRL_LOOP
            DCX H
            DCR C
            MVI A,BS
            CALL UART_PUTC
            MVI A,SPACE
            CALL UART_PUTC
            MVI A,BS
            CALL UART_PUTC
            JMP MRL_LOOP
MRL_DONE:   MVI M,00H
            CALL UART_CRLF
            RET
