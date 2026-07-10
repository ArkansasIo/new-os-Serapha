; Widget rendering placeholders.

GUI_DRAW_BUTTON:
            ; DE = button label string.
            CALL CPMX_TTY_WRITE
            RET

GUI_DRAW_LABEL:
            ; DE = label string.
            CALL CPMX_TTY_WRITE
            RET

GUI_DRAW_FIELD:
            ; DE = field text.
            CALL CPMX_TTY_WRITE
            RET
