; Disk controller routines.
; Requires ports.inc, bits.inc.

DISK_INIT:  XRA A
            OUT DISK_TRACK
            INR A
            OUT DISK_SECTOR
            RET

DISK_HOME:  XRA A
            OUT DISK_TRACK
            RET

DISK_SET_TRACK:
            OUT DISK_TRACK
            RET

DISK_SET_SECTOR:
            OUT DISK_SECTOR
            RET

DISK_SET_DMA:
            MOV A,L
            OUT DISK_DMA_LO
            MOV A,H
            OUT DISK_DMA_HI
            RET

DISK_READ_SECTOR:
            MVI A,DISK_CMD_READ
            OUT DISK_CMD
            JMP DISK_WAIT

DISK_WRITE_SECTOR:
            MVI A,DISK_CMD_WRITE
            OUT DISK_CMD
            JMP DISK_WAIT

DISK_WAIT:  IN DISK_STATUS
            ORA A
            JNZ DISK_WAIT
            XRA A
            RET
