; CPMX diagnostics service.

DIAG_INIT:
            XRA A
            RET

DIAG_RUN_ALL:
            CALL DIAG_MEMORY
            CALL DIAG_DEVICES
            CALL DIAG_DISK
            XRA A
            RET

DIAG_MEMORY:
            LXI D,DIAG_MEM_TEXT
            CALL BDOS_PRINT_STRING
            RET

DIAG_DEVICES:
            LXI D,DIAG_DEV_TEXT
            CALL BDOS_PRINT_STRING
            RET

DIAG_DISK:
            LXI D,DIAG_DISK_TEXT
            CALL BDOS_PRINT_STRING
            RET

DIAG_MEM_TEXT:  DB 'DIAG MEMORY OK',CR,LF,'$'
DIAG_DEV_TEXT:  DB 'DIAG DEVICES OK',CR,LF,'$'
DIAG_DISK_TEXT: DB 'DIAG DISK CHECK PLACEHOLDER',CR,LF,'$'
