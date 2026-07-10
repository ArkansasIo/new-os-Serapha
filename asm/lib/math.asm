; Small arithmetic helpers.

; ADD16
; In: HL = first, DE = second
; Out: HL = sum
ADD16:      DAD D
            RET

; CMP16
; In: HL = first, DE = second
; Out: A = 00H equal, 01H HL < DE, 02H HL > DE
CMP16:      MOV A,H
            CMP D
            JC CMP16_LT
            JNZ CMP16_GT
            MOV A,L
            CMP E
            JC CMP16_LT
            JNZ CMP16_GT
            XRA A
            RET
CMP16_LT:   MVI A,01H
            RET
CMP16_GT:   MVI A,02H
            RET

; MUL8
; In: B = multiplicand, C = multiplier
; Out: HL = product
MUL8:       LXI H,0000H
MUL8_LOOP:  MOV A,C
            ORA A
            RZ
            MOV E,B
            MVI D,00H
            DAD D
            DCR C
            JMP MUL8_LOOP
