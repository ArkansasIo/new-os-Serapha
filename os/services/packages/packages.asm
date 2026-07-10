; CPMX package and application catalog service.

PKG_COUNT:      DB 05H

PKG_INIT:
            XRA A
            RET

PKG_LIST:
            LXI D,PKG_LIST_TEXT
            CALL BDOS_PRINT_STRING
            RET

PKG_FIND:
            MVI A,CPMX_ERR_NOT_FOUND
            RET

PKG_LAUNCH:
            JMP APP_LAUNCH

PKG_LIST_TEXT:
            DB 'FILEMAN DBTOOL SHEET SETTINGS UIDEMO',CR,LF,'$'
