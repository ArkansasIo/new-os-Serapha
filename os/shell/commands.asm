; CPMX command names and command dispatcher stub.

CPMX_CMD_DISPATCH:
            ; HL points at command line.
            CALL SKIPSP
            MOV A,M
            ORA A
            RZ
            CALL TOUPPER
            CPI 'M'
            JZ CPMX_MENU_MAIN
            CPI 'V'
            JZ CPMX_CMD_VERSION
            MVI A,CPMX_ERR_NOT_FOUND
            RET

CPMX_CMD_VERSION:
            MVI C,CPMX_SVC_VERSION
            CALL CPMX_SYSCALL
            XCHG
            CALL BDOS_PRINT_STRING
            XRA A
            RET
