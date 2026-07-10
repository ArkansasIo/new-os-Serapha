; CPMX file manager app placeholder.

FILEMAN_MAIN:
            LXI D,FILEMAN_TITLE
            CALL BDOS_PRINT_STRING
            RET

FILEMAN_TITLE:
            DB 'CPMX FILE MANAGER',CR,LF,'$'
