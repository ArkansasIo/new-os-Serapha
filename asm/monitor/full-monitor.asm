; Full monitor composition file.
; Adjust INCLUDE syntax for your assembler if needed.

            ORG 0000H

; INCLUDE asm/include/ascii.inc
; INCLUDE asm/include/bits.inc
; INCLUDE asm/include/memory.inc
; INCLUDE asm/include/ports.inc
; INCLUDE asm/lib/hex.asm
; INCLUDE asm/lib/string.asm
; INCLUDE asm/drivers/uart.asm
; INCLUDE asm/drivers/disk.asm
; INCLUDE asm/monitor/lineedit.asm
; INCLUDE asm/monitor/dump.asm
; INCLUDE asm/monitor/commands.asm

RESET:      LXI SP,STACK_TOP
            CALL UART_INIT
            LXI H,FULL_BANNER
            CALL UART_PUTS
MON_LOOP:   LXI H,MON_PROMPT
            CALL UART_PUTS
            LXI H,MON_BUFFER
            MVI B,LINE_SIZE
            CALL MON_READLINE
            LXI H,MON_BUFFER
            CALL SKIPSP
            MOV A,M
            ORA A
            JZ MON_LOOP
            CALL MON_DISPATCH
            JMP MON_LOOP

FULL_BANNER:
            DB CR,LF,'CP/M COMPUTER FULL MONITOR',CR,LF,0
MON_PROMPT: DB 'MON> ',0
MON_BUFFER: DS LINE_SIZE+1

            END RESET
