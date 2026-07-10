; SQL-like command dispatcher.

SQL_DISPATCH:
            CALL SKIPSP
            MOV A,M
            CALL TOUPPER
            CPI 'S'
            JZ SQL_SELECT
            CPI 'I'
            JZ SQL_INSERT
            CPI 'D'
            JZ SQL_DELETE
            MVI A,CPMX_ERR_NOT_FOUND
            RET

SQL_SELECT:
            LXI D,SQL_SELECT_MSG
            CALL BDOS_PRINT_STRING
            XRA A
            RET

SQL_INSERT:
            LXI D,SQL_INSERT_MSG
            CALL BDOS_PRINT_STRING
            XRA A
            RET

SQL_DELETE:
            LXI D,SQL_DELETE_MSG
            CALL BDOS_PRINT_STRING
            XRA A
            RET

SQL_SELECT_MSG:
            DB 'SELECT command accepted',CR,LF,'$'
SQL_INSERT_MSG:
            DB 'INSERT command accepted',CR,LF,'$'
SQL_DELETE_MSG:
            DB 'DELETE command accepted',CR,LF,'$'
