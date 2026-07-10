; CPMX settings service.

SETTINGS_INIT:
            XRA A
            RET

SETTINGS_SHOW:
            LXI D,SETTINGS_SHOW_TEXT
            CALL BDOS_PRINT_STRING
            RET

SETTINGS_SAVE:
            MVI A,CPMX_PERM_WRITE
            CALL CPMX_CHECK_PERM
            RNZ
            XRA A
            RET

SETTINGS_LOAD_DEFAULTS:
            CALL CPMX_CFG_INIT
            XRA A
            RET

SETTINGS_SHOW_TEXT:
            DB 'SETTINGS SERVICE',CR,LF,'$'
