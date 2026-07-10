; CP/M transient program example.
; Assemble to a COM file loaded at 0100H.

            ORG 0100H

BDOS        EQU 0005H
PRINT       EQU 09H
EXIT        EQU 00H

START:      MVI C,PRINT
            LXI D,MSG
            CALL BDOS
            MVI C,EXIT
            CALL BDOS

MSG:        DB 'Hello from CP/M$'

            END START
