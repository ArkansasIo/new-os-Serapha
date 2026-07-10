; CP/M 2.2-style BIOS skeleton.
; This is a starting point, not a finished BIOS.

UART_DATA   EQU 00H
UART_STATUS EQU 01H
DISK_CMD    EQU 10H
DISK_TRACK  EQU 11H
DISK_SECTOR EQU 12H
DISK_DMA_LO EQU 13H
DISK_DMA_HI EQU 14H
DISK_STATUS EQU 15H

TX_READY    EQU 02H
RX_READY    EQU 01H

DISK_READ   EQU 01H
DISK_WRITE  EQU 02H

            ORG 0E000H

BOOT:       JMP COLD_BOOT
WBOOT:      JMP WARM_BOOT
CONST:      JMP CON_STATUS
CONIN:      JMP CON_INPUT
CONOUT:     JMP CON_OUTPUT
LIST:       JMP LIST_OUTPUT
PUNCH:      JMP PUNCH_OUTPUT
READER:     JMP READER_INPUT
HOME:       JMP DISK_HOME
SELDSK:     JMP SELECT_DISK
SETTRK:     JMP SET_TRACK
SETSEC:     JMP SET_SECTOR
SETDMA:     JMP SET_DMA
READ:       JMP READ_SECTOR
WRITE:      JMP WRITE_SECTOR
LISTST:     JMP LIST_STATUS
SECTRAN:    JMP SECTOR_TRANSLATE

COLD_BOOT:
            LXI SP,STACK
            MVI C,0
            JMP 0000H        ; Replace with CCP entry after system generation.

WARM_BOOT:
            LXI SP,STACK
            JMP 0000H        ; Replace with CCP entry after loading CP/M.

CON_STATUS:
            IN UART_STATUS
            ANI RX_READY
            RZ
            MVI A,0FFH
            RET

CON_INPUT:
            IN UART_STATUS
            ANI RX_READY
            JZ CON_INPUT
            IN UART_DATA
            RET

CON_OUTPUT:
            MOV A,C
CON_WAIT:   PUSH PSW
            IN UART_STATUS
            ANI TX_READY
            JNZ CON_SEND
            POP PSW
            JMP CON_WAIT
CON_SEND:   POP PSW
            OUT UART_DATA
            RET

LIST_OUTPUT:
PUNCH_OUTPUT:
            RET

READER_INPUT:
            MVI A,1AH        ; CP/M EOF.
            RET

DISK_HOME:
            XRA A
            STA CUR_TRACK
            RET

SELECT_DISK:
            MOV A,C
            STA CUR_DISK
            LXI H,DPH0
            RET

SET_TRACK:
            MOV A,C
            STA CUR_TRACK
            RET

SET_SECTOR:
            MOV A,C
            STA CUR_SECTOR
            RET

SET_DMA:
            MOV A,C
            STA DMA_ADDR
            MOV A,B
            STA DMA_ADDR+1
            RET

READ_SECTOR:
            MVI A,DISK_READ
            CALL DISK_IO
            RET

WRITE_SECTOR:
            MVI A,DISK_WRITE
            CALL DISK_IO
            RET

DISK_IO:
            OUT DISK_CMD
            LDA CUR_TRACK
            OUT DISK_TRACK
            LDA CUR_SECTOR
            OUT DISK_SECTOR
            LDA DMA_ADDR
            OUT DISK_DMA_LO
            LDA DMA_ADDR+1
            OUT DISK_DMA_HI
WAIT_DISK:  IN DISK_STATUS
            ORA A
            JNZ WAIT_DISK
            XRA A            ; Return 0 for success.
            RET

LIST_STATUS:
            XRA A
            RET

SECTOR_TRANSLATE:
            MOV L,C
            MOV H,B
            RET

DPH0:       DW 0000H
            DW 0000H
            DW 0000H
            DW 0000H
            DW DIRBUF
            DW DPB0
            DW CSV0
            DW ALV0

DPB0:       DW 26            ; Sectors per track.
            DB 3             ; Block shift.
            DB 7             ; Block mask.
            DB 0             ; Extent mask.
            DW 242           ; Highest block number.
            DW 63            ; Highest directory entry.
            DB 0C0H          ; Allocation bitmap 0.
            DB 00H           ; Allocation bitmap 1.
            DW 16            ; Check vector size.
            DW 2             ; Reserved tracks.

CUR_DISK:   DB 0
CUR_TRACK:  DB 0
CUR_SECTOR: DB 1
DMA_ADDR:   DW 0080H

DIRBUF:     DS 128
CSV0:       DS 16
ALV0:       DS 32
STACK:      DS 64

            END BOOT
