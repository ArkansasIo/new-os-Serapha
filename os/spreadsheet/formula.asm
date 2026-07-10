; Spreadsheet formula evaluator placeholders.

FORMULA_EVAL:
            ; HL = formula text, result returned in DE as integer.
            LXI D,0000H
            XRA A
            RET

FORMULA_RECALC_ALL:
            XRA A
            RET
