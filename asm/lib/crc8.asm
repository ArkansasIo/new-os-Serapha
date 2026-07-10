; Simple XOR checksum helper.

; CRC8_XOR
; In: HL = data, BC = length
; Out: A = XOR checksum
CRC8_XOR:   XRA A
CRC_LOOP:   MOV D,A
            MOV A,B
            ORA C
            MOV A,D
            RZ
            XRA M
            INX H
            DCX B
            JMP CRC_LOOP
