; CPMX device registry.

CPMX_DEV_MAX        EQU 8
CPMX_DEV_SIZE       EQU 8

; record: type, status, read vector, write vector, name[4]
CPMX_DEVICES:       DS CPMX_DEV_MAX * CPMX_DEV_SIZE

CPMX_DEV_INIT:
            LXI H,CPMX_DEVICES
            LXI B,CPMX_DEV_MAX * CPMX_DEV_SIZE
            XRA A
            CALL MEMSET
            RET

CPMX_DEV_REGISTER:
            XRA A
            RET

CPMX_DEV_FIND:
            MVI A,CPMX_ERR_NOT_FOUND
            RET
