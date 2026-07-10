; CPMX event queue.

CPMX_EVENT_MAX      EQU 16
CPMX_EVENT_QUEUE:   DS CPMX_EVENT_MAX
CPMX_EVENT_HEAD:    DB 00H
CPMX_EVENT_TAIL:    DB 00H

CPMX_EVENT_INIT:
            XRA A
            STA CPMX_EVENT_HEAD
            STA CPMX_EVENT_TAIL
            RET

CPMX_EVENT_PUSH:
            ; A = event code. Placeholder queue logic.
            STA CPMX_EVENT_QUEUE
            XRA A
            RET

CPMX_EVENT_POLL:
            LDA CPMX_EVENT_QUEUE
            RET
