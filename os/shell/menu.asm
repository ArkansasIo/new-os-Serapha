; CPMX shell main menu.

CPMX_MENU_MAIN:
            LXI D,CPMX_MENU_TEXT
            CALL BDOS_PRINT_STRING
            CALL CON_GETC
            CPI '1'
            JZ CPMX_MENU_FILES
            CPI '2'
            JZ CPMX_MENU_DB
            CPI '3'
            JZ CPMX_MENU_SHEET
            CPI '4'
            JZ CPMX_MENU_SETTINGS
            CPI 'Q'
            JZ CPMX_MENU_EXIT
            CPI 'q'
            JZ CPMX_MENU_EXIT
            JMP CPMX_MENU_MAIN

CPMX_MENU_FILES:
            LXI D,CPMX_FILES_TEXT
            CALL BDOS_PRINT_STRING
            JMP CPMX_MENU_MAIN

CPMX_MENU_DB:
            LXI D,CPMX_DB_TEXT
            CALL BDOS_PRINT_STRING
            JMP CPMX_MENU_MAIN

CPMX_MENU_SHEET:
            LXI D,CPMX_SHEET_TEXT
            CALL BDOS_PRINT_STRING
            JMP CPMX_MENU_MAIN

CPMX_MENU_SETTINGS:
            LXI D,CPMX_SETTINGS_TEXT
            CALL BDOS_PRINT_STRING
            JMP CPMX_MENU_MAIN

CPMX_MENU_EXIT:
            RET

CPMX_MENU_TEXT:
            DB CR,LF,'CPMX MAIN MENU',CR,LF
            DB '1 Files',CR,LF
            DB '2 Database',CR,LF
            DB '3 Spreadsheet',CR,LF
            DB '4 Settings',CR,LF
            DB 'Q Quit',CR,LF,'$'
CPMX_FILES_TEXT:
            DB CR,LF,'Files submenu',CR,LF,'$'
CPMX_DB_TEXT:
            DB CR,LF,'Database submenu',CR,LF,'$'
CPMX_SHEET_TEXT:
            DB CR,LF,'Spreadsheet submenu',CR,LF,'$'
CPMX_SETTINGS_TEXT:
            DB CR,LF,'Settings submenu',CR,LF,'$'
