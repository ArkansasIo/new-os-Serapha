; CPMX database tool app.

DBTOOL_MAIN:
            LXI D,DBTOOL_TITLE
            CALL BDOS_PRINT_STRING
            RET

DBTOOL_TITLE:
            DB 'CPMX DATABASE TOOL',CR,LF,'$'
