; Table lookup helpers.

; FIND_BYTE
; In: HL = table, B = length, A = byte
; Out: carry clear and HL points at match; carry set if not found
FIND_BYTE:  MOV C,A
FB_LOOP:    MOV A,B
            ORA A
            JZ FB_NO
            MOV A,M
            CMP C
            JZ FB_YES
            INX H
            DCR B
            JMP FB_LOOP
FB_YES:     ORA A
            RET
FB_NO:      STC
            RET

; JUMP_TABLE
; In: A = zero-based entry, HL = table of 16-bit addresses
; Out: jumps to selected address
JUMP_TABLE: ADD A
            MOV E,A
            MVI D,00H
            DAD D
            MOV E,M
            INX H
            MOV D,M
            XCHG
            PCHL
