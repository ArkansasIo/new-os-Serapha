; CPMX GUI API demo app.

UIDEMO_MAIN:
            CALL GUI_INIT
            CALL GUI_DRAW_SCREEN
            CALL GUI_OPEN_DIALOG
            XRA A
            RET
