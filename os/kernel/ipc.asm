; Tiny mailbox IPC for cooperative app components.

CPMX_MAILBOX_SIZE   EQU 16
CPMX_MAILBOX:       DS CPMX_MAILBOX_SIZE
CPMX_MAILBOX_FLAG:  DB 00H

CPMX_IPC_SEND:
            ; A = message code.
            STA CPMX_MAILBOX
            MVI A,01H
            STA CPMX_MAILBOX_FLAG
            XRA A
            RET

CPMX_IPC_RECV:
            LDA CPMX_MAILBOX_FLAG
            ORA A
            JZ CIR_EMPTY
            XRA A
            STA CPMX_MAILBOX_FLAG
            LDA CPMX_MAILBOX
            RET
CIR_EMPTY:  MVI A,CPMX_ERR_NOT_FOUND
            RET
