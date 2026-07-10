; Permission and option checks.

CPMX_PERM_READ      EQU 01H
CPMX_PERM_WRITE     EQU 02H
CPMX_PERM_EXEC      EQU 04H
CPMX_PERM_ADMIN     EQU 80H

CPMX_CURRENT_PERMS: DB CPMX_PERM_READ + CPMX_PERM_WRITE + CPMX_PERM_EXEC

; In: A = required mask. Out: A = 0 ok, error otherwise.
CPMX_CHECK_PERM:
            MOV B,A
            LDA CPMX_CURRENT_PERMS
            ANA B
            CMP B
            JNZ CCP_DENY
            XRA A
            RET
CCP_DENY:   MVI A,CPMX_ERR_READ_ONLY
            RET
