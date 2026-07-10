; Fixed-length table helpers.

DB_TABLE_HEADER_SIZE EQU 16
DB_RECORD_DELETED    EQU 0E5H

; In: HL = table header
DB_TABLE_OPEN:
            XRA A
            RET

; In: HL = record, B = record size
DB_RECORD_CLEAR:
            MVI A,00H
            MOV C,B
            MVI B,00H
            CALL MEMSET
            RET

DB_RECORD_MARK_DELETED:
            MVI M,DB_RECORD_DELETED
            XRA A
            RET
