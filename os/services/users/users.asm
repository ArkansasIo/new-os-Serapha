; CPMX users service.

USER_NAME_SIZE      EQU 16
CURRENT_USER_NAME:  DB 'OPERATOR        '
CURRENT_USER_ID:    DB 00H

USERS_INIT:
            XRA A
            STA CURRENT_USER_ID
            RET

USERS_CURRENT:
            LXI H,CURRENT_USER_NAME
            XRA A
            RET

USERS_SET:
            ; A = user id.
            STA CURRENT_USER_ID
            XRA A
            RET

USERS_REQUIRE_ADMIN:
            MVI A,CPMX_PERM_ADMIN
            JMP CPMX_CHECK_PERM
