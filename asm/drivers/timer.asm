; Minimal timer placeholders.
; Requires ports.inc.

TIMER_INIT: XRA A
            OUT TIMER_CONTROL
            RET

TIMER_READ: IN TIMER_COUNTER
            RET

TIMER_WAIT:
            MOV B,A
TW_LOOP:    DCR B
            JNZ TW_LOOP
            RET
