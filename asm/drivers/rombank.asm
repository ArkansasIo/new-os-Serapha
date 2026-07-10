; ROM banking helper.
; Requires ports.inc.

ROM_OFF:    XRA A
            OUT ROM_DISABLE
            RET
