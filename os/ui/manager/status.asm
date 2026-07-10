; Status bar routines.

GUI_DRAW_STATUS:
            LXI D,GUI_STATUS_TEXT
            CALL CPMX_TTY_WRITE
            RET

GUI_STATUS_TEXT:
            DB ESC,'[24;1H'
            DB 'Drive A:  User 0  Mode MENU  Ready                                             $'
