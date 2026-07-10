; Common bit masks and command values.

BIT0            EQU 01H
BIT1            EQU 02H
BIT2            EQU 04H
BIT3            EQU 08H
BIT4            EQU 10H
BIT5            EQU 20H
BIT6            EQU 40H
BIT7            EQU 80H

UART_RX_READY   EQU BIT0
UART_TX_READY   EQU BIT1

DISK_CMD_NONE   EQU 00H
DISK_CMD_READ   EQU 01H
DISK_CMD_WRITE  EQU 02H

OK              EQU 00H
ERR             EQU 01H
