; Text parsing helpers.

; PARSE_HEX_BYTE
; In:  HL = two ASCII hex digits
; Out: A = byte, carry set on error, HL advanced by two on success
PARSE_HEX_BYTE:
            MOV A,M
            CALL HEX_NIBBLE
            RC
            RLC
            RLC
            RLC
            RLC
            MOV B,A
            INX H
            MOV A,M
            CALL HEX_NIBBLE
            RC
            ORA B
            INX H
            RET

; PARSE_HEX_WORD
; In:  HL = four ASCII hex digits
; Out: DE = word, carry set on error
PARSE_HEX_WORD:
            CALL PARSE_HEX_BYTE
            RC
            MOV D,A
            CALL PARSE_HEX_BYTE
            RC
            MOV E,A
            RET
