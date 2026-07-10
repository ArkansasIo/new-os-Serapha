; CPMX syscall dispatcher.
; In: C = service number, registers vary by service.

CPMX_SYSCALL:
            MOV A,C
            CPI CPMX_SYS_MAX
            JNC CPMX_SYS_BAD
            LXI H,CPMX_SYS_TABLE
            ADD A
            MOV E,A
            MVI D,00H
            DAD D
            MOV E,M
            INX H
            MOV D,M
            XCHG
            PCHL

CPMX_SYS_BAD:
            MVI A,CPMX_ERR_BAD_SERVICE
            RET

CPMX_SYS_TABLE:
            DW CPMX_SYS_VERSION
            DW CPMX_SYS_PRINT
            DW CPMX_SYS_READKEY
            DW CPMX_SYS_OPEN
            DW CPMX_SYS_CLOSE
            DW CPMX_SYS_READ
            DW CPMX_SYS_WRITE
            DW CPMX_SYS_ALLOC
            DW CPMX_SYS_FREE
            DW CPMX_SYS_GETCFG
            DW CPMX_SYS_SETCFG
            DW CPMX_SYS_EVENT

CPMX_SYS_MAX EQU 12

CPMX_SYS_VERSION:
            LXI H,CPMX_VERSION_TEXT
            XRA A
            RET

CPMX_SYS_PRINT:
            JMP BDOS_PRINT_STRING

CPMX_SYS_READKEY:
            JMP CON_GETC

CPMX_SYS_OPEN:
CPMX_SYS_CLOSE:
CPMX_SYS_READ:
CPMX_SYS_WRITE:
            JMP CPMX_FILE_STUB

CPMX_SYS_ALLOC:
            JMP CPMX_MEM_ALLOC

CPMX_SYS_FREE:
            JMP CPMX_MEM_FREE

CPMX_SYS_GETCFG:
            JMP CPMX_CFG_GET

CPMX_SYS_SETCFG:
            JMP CPMX_CFG_SET

CPMX_SYS_EVENT:
            JMP CPMX_EVENT_POLL

CPMX_VERSION_TEXT:
            DB 'CPMX 0.1$'
