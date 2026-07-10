; CP/M .COM program startup helpers.
; Programs enter at 0100H with a valid BDOS vector at 0005H.

            ORG 0100H

COM_START:  JMP MAIN

COM_EXIT:   MVI C,BDOS_EXIT
            CALL BDOS
            RET
