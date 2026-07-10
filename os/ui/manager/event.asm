; GUI event reader.

GUI_LAST_EVENT:     DB GUI_EVENT_NONE
GUI_LAST_KEY:       DB 00H

GUI_READ_EVENT:
            CALL CPMX_TTY_READ
            STA GUI_LAST_KEY
            MVI A,GUI_EVENT_KEY
            STA GUI_LAST_EVENT
            XRA A
            RET
