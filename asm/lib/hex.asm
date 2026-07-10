; Hex conversion routines.

; NIBBLE_HEX
; In: A = low nibble
; Out: A = ASCII hex digit
NIBBLE_HEX: ANI 0FH
            CPI 0AH
            JC NH_DIGIT
            ADI 07H
NH_DIGIT:   ADI '0'
            RET

; BYTE_HEX
; In: A = byte
; Out: D = high ASCII digit, E = low ASCII digit
BYTE_HEX:   MOV B,A
            RRC
            RRC
            RRC
            RRC
            CALL NIBBLE_HEX
            MOV D,A
            MOV A,B
            CALL NIBBLE_HEX
            MOV E,A
            RET

; HEX_NIBBLE
; In: A = ASCII hex digit
; Out: A = value, carry set on error
HEX_NIBBLE: CPI '0'
            JC HN_BAD
            CPI '9'+1
            JC HN_DEC
            CPI 'A'
            JC HN_BAD
            CPI 'F'+1
            JC HN_UP
            CPI 'a'
            JC HN_BAD
            CPI 'f'+1
            JNC HN_BAD
            SUI 'a'-10
            ORA A
            RET
HN_UP:      SUI 'A'-10
            ORA A
            RET
HN_DEC:     SUI '0'
            ORA A
            RET
HN_BAD:     STC
            RET
