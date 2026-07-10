; GUI API example call sequence.

GUI_EXAMPLE:
            CALL GUI_INIT
            CALL GUI_DRAW_SCREEN
            MVI C,01H
            CALL GUI_SET_FOCUS
            CALL GUI_READ_EVENT
            RET
