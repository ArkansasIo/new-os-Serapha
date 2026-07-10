; Generic expansion GPIO placeholders.
; Requires ports.inc.

GPIO_READ0: IN EXP_BASE
            RET

GPIO_WRITE0:
            OUT EXP_BASE
            RET

GPIO_READ1: IN EXP_BASE+1
            RET

GPIO_WRITE1:
            OUT EXP_BASE+1
            RET
