; String helper routines.
; HL usually points at input text.

; STRLEN
; In:  HL = zero-terminated string
; Out: BC = length
STRLEN:     LXI B,0000H
SL_LOOP:    MOV A,M
            ORA A
            RZ
            INX H
            INX B
            JMP SL_LOOP

; STREQ
; In:  HL = first zero-terminated string, DE = second
; Out: A = 00H equal, 01H different
STREQ:      LDAX D
            CMP M
            JNZ STR_NE
            ORA A
            JZ STR_EQ
            INX H
            INX D
            JMP STREQ
STR_EQ:     XRA A
            RET
STR_NE:     MVI A,01H
            RET

; TOUPPER
; In:  A = character
; Out: A = uppercase character if alphabetic
TOUPPER:    CPI 'a'
            RC
            CPI 'z'+1
            RNC
            SUI 20H
            RET

; SKIPSP
; In:  HL = text
; Out: HL = first non-space or non-tab
SKIPSP:     MOV A,M
            CPI SPACE
            JZ SKIP_NEXT
            CPI TAB
            JZ SKIP_NEXT
            RET
SKIP_NEXT:  INX H
            JMP SKIPSP
