; CPMX settings app.

SETTINGS_MAIN:
            LXI D,SETTINGS_TITLE
            CALL BDOS_PRINT_STRING
            RET

SETTINGS_TITLE:
            DB 'CPMX SETTINGS',CR,LF,'$'
