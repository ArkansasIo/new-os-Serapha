; CP/M BIOS disk module.

BIOS_DISK_HOME:
            XRA A
            STA BIOS_CUR_TRACK
            CALL DISK_HOME
            RET

BIOS_SELECT_DISK:
            MOV A,C
            STA BIOS_CUR_DISK
            LXI H,BIOS_DPH0
            RET

BIOS_SET_TRACK:
            MOV A,C
            STA BIOS_CUR_TRACK
            CALL DISK_SET_TRACK
            RET

BIOS_SET_SECTOR:
            MOV A,C
            STA BIOS_CUR_SECTOR
            CALL DISK_SET_SECTOR
            RET

BIOS_SET_DMA:
            MOV A,C
            STA BIOS_DMA_ADDR
            MOV A,B
            STA BIOS_DMA_ADDR+1
            MOV L,C
            MOV H,B
            CALL DISK_SET_DMA
            RET

BIOS_READ_SECTOR:
            CALL DISK_READ_SECTOR
            RET

BIOS_WRITE_SECTOR:
            CALL DISK_WRITE_SECTOR
            RET

BIOS_SECTOR_TRANSLATE:
            MOV L,C
            MOV H,B
            RET
