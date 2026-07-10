; Workbook routines.

WORKBOOK_OPEN:
            XRA A
            RET

WORKBOOK_SAVE:
            XRA A
            RET

WORKBOOK_NEW:
            CALL SHEET_CELL_CLEAR
            XRA A
            RET
