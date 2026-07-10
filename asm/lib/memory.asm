; Memory helper routines.

; MEMSET
; In: HL = destination, BC = length, A = fill byte
MEMSET:     MOV D,A
            MOV A,B
            ORA C
            MOV A,D
            RZ
MS_LOOP:    MOV M,A
            DCX B
            MOV D,A
            MOV A,B
            ORA C
            MOV A,D
            RZ
            INX H
            JMP MS_LOOP

; MEMCPY
; In: HL = source, DE = destination, BC = length
MEMCPY:     MOV A,B
            ORA C
            RZ
            MOV A,M
            STAX D
            INX H
            INX D
            DCX B
            JMP MEMCPY

; MEMCMP
; In: HL = first, DE = second, BC = length
; Out: A = 00H equal, 01H different
MEMCMP:     MOV A,B
            ORA C
            JZ MEMCMP_EQ
            LDAX D
            CMP M
            JNZ MEMCMP_NE
            INX H
            INX D
            DCX B
            JMP MEMCMP
MEMCMP_EQ:  XRA A
            RET
MEMCMP_NE:  MVI A,01H
            RET
