; CPMX administration service.

ADMIN_INIT:
            XRA A
            RET

ADMIN_SHOW_SYSTEM:
            LXI D,ADMIN_SYSTEM_TEXT
            CALL BDOS_PRINT_STRING
            RET

ADMIN_RELOAD_CONFIG:
            CALL CPMX_CFG_INIT
            XRA A
            RET

ADMIN_SYSTEM_TEXT:
            DB 'CPMX SYSTEM ADMIN',CR,LF,'$'
