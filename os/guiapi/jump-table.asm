; CPMX GUI API jump table.

GUI_API_BASE:
            JMP GUI_INIT
            JMP GUI_CLEAR
            JMP GUI_DRAW_SCREEN
            JMP GUI_DRAW_MENU
            JMP GUI_DRAW_STATUS
            JMP GUI_OPEN_DIALOG
            JMP GUI_CLOSE_DIALOG
            JMP GUI_READ_EVENT
            JMP GUI_SET_FOCUS
            JMP GUI_GET_FOCUS
            JMP GUI_SET_THEME
            JMP GUI_INVALIDATE
