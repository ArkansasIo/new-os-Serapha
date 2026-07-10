; Minimal 8080/Z80 ROM monitor for the CP/M computer project.
; Adjust I/O port constants to match your hardware or emulator.

UART_DATA   EQU 00H
UART_STATUS EQU 01H
ROM_DISABLE EQU 1FH

TX_READY    EQU 02H
RX_READY    EQU 01H

STACK_TOP   EQU 0FFFFH

            ORG 0000H

RESET:      LXI SP,STACK_TOP
            LXI H,BANNER
            CALL PUTS
MAIN:       CALL GETC
            CPI 03H          ; Ctrl-C prints banner again.
            JZ RESET
            CALL PUTC
            JMP MAIN

PUTS:       MOV A,M
            ORA A
            RZ
            CALL PUTC
            INX H
            JMP PUTS

PUTC:       PUSH PSW
PUTC_WAIT:  IN UART_STATUS
            ANI TX_READY
            JZ PUTC_WAIT
            POP PSW
            OUT UART_DATA
            RET

GETC:       IN UART_STATUS
            ANI RX_READY
            JZ GETC
            IN UART_DATA
            RET

; Call this after copying boot code into low RAM.
DISABLE_ROM:
            XRA A
            OUT ROM_DISABLE
            RET

BANNER:     DB 0DH,0AH
            DB 'CP/M COMPUTER MONITOR',0DH,0AH
            DB 'Type characters to echo. Ctrl-C resets banner.',0DH,0AH,0

            END RESET
