; CPMX GUI manager core.

GUI_WIDTH:          DB 80
GUI_HEIGHT:         DB 24
GUI_DIRTY:          DB 01H
GUI_FOCUS_ID:       DB 00H

GUI_INIT:
            MVI A,80
            STA GUI_WIDTH
            MVI A,24
            STA GUI_HEIGHT
            MVI A,01H
            STA GUI_DIRTY
            XRA A
            STA GUI_FOCUS_ID
            RET

GUI_CLEAR:
            JMP CPMX_TTY_CLEAR

GUI_INVALIDATE:
            MVI A,01H
            STA GUI_DIRTY
            RET

GUI_SET_FOCUS:
            MOV A,C
            STA GUI_FOCUS_ID
            XRA A
            RET

GUI_GET_FOCUS:
            LDA GUI_FOCUS_ID
            RET

GUI_SET_THEME:
            XRA A
            RET
