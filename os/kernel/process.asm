; CPMX process/control-block records.

CPMX_PROC_MAX       EQU 8
CPMX_PROC_SIZE      EQU 16

; record: state, drive, user, reserved, name[8], entry[2], stack[2]
CPMX_PROC_TABLE:    DS CPMX_PROC_MAX * CPMX_PROC_SIZE

CPMX_PROC_INIT:
            LXI H,CPMX_PROC_TABLE
            LXI B,CPMX_PROC_MAX * CPMX_PROC_SIZE
            XRA A
            CALL MEMSET
            RET

CPMX_PROC_CURRENT:  DB 00H

CPMX_PROC_SET_CURRENT:
            STA CPMX_PROC_CURRENT
            RET

CPMX_PROC_GET_CURRENT:
            LDA CPMX_PROC_CURRENT
            RET
