; Hex library smoke test.

            ORG 0100H

TEST_HEX:   MVI A,0ABH
            CALL BYTE_HEX
            MOV A,D
            CPI 'A'
            JNZ HEX_FAIL
            MOV A,E
            CPI 'B'
            JNZ HEX_FAIL
            LXI D,HEX_OK_MSG
            CALL BDOS_PRINT_STRING
            JMP BDOS_EXIT_PROGRAM
HEX_FAIL:   LXI D,HEX_FAIL_MSG
            CALL BDOS_PRINT_STRING
            JMP BDOS_EXIT_PROGRAM

HEX_OK_MSG: DB 'HEX OK$'
HEX_FAIL_MSG:
            DB 'HEX FAIL$'

            END TEST_HEX
