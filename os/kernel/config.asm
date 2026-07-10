; CPMX runtime configuration registry.

CPMX_CFG_COUNT      EQU 8
CPMX_CFG_SIZE       EQU 16
CPMX_CFG_TABLE:     DS CPMX_CFG_COUNT * CPMX_CFG_SIZE

CPMX_CFG_INIT:
            LXI H,CPMX_CFG_TABLE
            LXI B,CPMX_CFG_COUNT * CPMX_CFG_SIZE
            XRA A
            CALL MEMSET
            RET

CPMX_CFG_GET:
            MVI A,CPMX_ERR_NOT_FOUND
            RET

CPMX_CFG_SET:
            XRA A
            RET
