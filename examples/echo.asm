; CP/M echo example.
; Reads one console character and writes it back.

            ORG 0100H

BDOS        EQU 0005H
CONIN       EQU 01H
CONOUT      EQU 02H
EXIT        EQU 00H

START:      MVI C,CONIN
            CALL BDOS
            MOV E,A
            MVI C,CONOUT
            CALL BDOS
            MVI C,EXIT
            CALL BDOS

            END START
