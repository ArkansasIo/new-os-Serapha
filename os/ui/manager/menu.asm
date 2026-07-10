; Menu drawing routines.

GUI_DRAW_MENU:
            LXI D,GUI_MENU_TEXT
            CALL CPMX_TTY_WRITE
            RET

GUI_MENU_TEXT:
            DB '| [F]iles  [D]atabase  [S]preadsheet  Se[t]tings  [H]elp  [Q]uit              |',CR,LF
            DB '+------------------------------------------------------------------------------+',CR,LF,'$'
