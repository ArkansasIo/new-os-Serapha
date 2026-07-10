; Screen drawing routines.

GUI_DRAW_SCREEN:
            CALL GUI_CLEAR
            LXI D,GUI_TITLE_TEXT
            CALL CPMX_TTY_WRITE
            CALL GUI_DRAW_MENU
            CALL GUI_DRAW_STATUS
            XRA A
            STA GUI_DIRTY
            RET

GUI_TITLE_TEXT:
            DB ESC,'[1;1H'
            DB '+------------------------------------------------------------------------------+',CR,LF
            DB '| CPMX Operating Environment                                                   |',CR,LF
            DB '+------------------------------------------------------------------------------+',CR,LF,'$'
