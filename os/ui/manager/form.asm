; Form routines.

GUI_FORM_FIELD:     DB 00H

GUI_FORM_NEXT_FIELD:
            LDA GUI_FORM_FIELD
            INR A
            STA GUI_FORM_FIELD
            RET

GUI_FORM_PREV_FIELD:
            LDA GUI_FORM_FIELD
            ORA A
            RZ
            DCR A
            STA GUI_FORM_FIELD
            RET
