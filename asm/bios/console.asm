; CP/M BIOS console module.

BIOS_CON_STATUS:
            JMP UART_STAT

BIOS_CON_INPUT:
            JMP UART_GETC

BIOS_CON_OUTPUT:
            MOV A,C
            JMP UART_PUTC

BIOS_LIST_OUTPUT:
BIOS_PUNCH_OUTPUT:
            RET

BIOS_READER_INPUT:
            MVI A,1AH
            RET

BIOS_LIST_STATUS:
            XRA A
            RET
