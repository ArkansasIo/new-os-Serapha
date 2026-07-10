; Spreadsheet cell routines.

SHEET_CELL_SIZE      EQU 32
SHEET_MAX_CELLS      EQU 128
SHEET_CELLS:         DS SHEET_CELL_SIZE * SHEET_MAX_CELLS

SHEET_CELL_CLEAR:
            LXI H,SHEET_CELLS
            LXI B,SHEET_CELL_SIZE * SHEET_MAX_CELLS
            XRA A
            CALL MEMSET
            RET

SHEET_CELL_SET:
            XRA A
            RET

SHEET_CELL_GET:
            XRA A
            RET
