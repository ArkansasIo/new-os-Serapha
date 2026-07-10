; CPMX spreadsheet app.

SHEET_MAIN:
            LXI D,SHEET_TITLE
            CALL BDOS_PRINT_STRING
            RET

SHEET_TITLE:
            DB 'CPMX SPREADSHEET',CR,LF,'$'
