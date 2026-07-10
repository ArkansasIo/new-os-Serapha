; CPMX high-level file service.

FILES_INIT:
            XRA A
            RET

FILES_LIST:
            LXI D,FILES_LIST_TEXT
            CALL BDOS_PRINT_STRING
            RET

FILES_COPY:
            MVI A,CPMX_ERR_NOT_FOUND
            RET

FILES_DELETE:
            MVI A,CPMX_PERM_WRITE
            CALL CPMX_CHECK_PERM
            RNZ
            XRA A
            RET

FILES_RENAME:
            MVI A,CPMX_PERM_WRITE
            CALL CPMX_CHECK_PERM
            RNZ
            XRA A
            RET

FILES_LIST_TEXT:
            DB 'FILES LIST PLACEHOLDER',CR,LF,'$'
