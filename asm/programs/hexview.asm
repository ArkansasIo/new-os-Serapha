; CP/M memory hex viewer sketch.

            ORG 0100H

MAIN:       LXI D,HEXVIEW_MSG
            CALL BDOS_PRINT_STRING
            LXI H,0100H
            MVI B,04H
            CALL MON_DUMP
            JMP BDOS_EXIT_PROGRAM

HEXVIEW_MSG:
            DB 'HEXVIEW 0100H',CR,LF,'$'

            END MAIN
