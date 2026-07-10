; CP/M BIOS boot module.

BIOS_COLD_BOOT:
            LXI SP,STACK_TOP
            CALL UART_INIT
            CALL DISK_INIT
            MVI C,00H
            JMP 0000H

BIOS_WARM_BOOT:
            LXI SP,STACK_TOP
            CALL UART_INIT
            JMP 0000H
