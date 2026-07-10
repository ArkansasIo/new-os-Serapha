; Load CP/M reserved system tracks.
; This is a sketch for final hardware integration.

LOAD_SYSTEM:
            LXI H,BIOS_BASE
            CALL DISK_SET_DMA
            XRA A
            CALL DISK_SET_TRACK
            MVI A,01H
            CALL DISK_SET_SECTOR
            CALL DISK_READ_SECTOR
            RET
