; Simple index placeholders.

DB_INDEX_MAX_KEYS    EQU 32
DB_INDEX_KEY_SIZE    EQU 8
DB_INDEX_TABLE:      DS DB_INDEX_MAX_KEYS * DB_INDEX_KEY_SIZE

DB_INDEX_INIT:
            LXI H,DB_INDEX_TABLE
            LXI B,DB_INDEX_MAX_KEYS * DB_INDEX_KEY_SIZE
            XRA A
            CALL MEMSET
            RET

DB_INDEX_FIND:
            MVI A,CPMX_ERR_NOT_FOUND
            RET
