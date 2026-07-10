; Memory library smoke test.

            ORG 0100H

TEST_MEM:   LXI H,0200H
            LXI B,0010H
            MVI A,0A5H
            CALL MEMSET
            LXI H,0200H
            MVI A,0A5H
            CMP M
            JNZ MEM_FAIL
            LXI D,MEM_OK_MSG
            CALL BDOS_PRINT_STRING
            JMP BDOS_EXIT_PROGRAM
MEM_FAIL:   LXI D,MEM_FAIL_MSG
            CALL BDOS_PRINT_STRING
            JMP BDOS_EXIT_PROGRAM

MEM_OK_MSG: DB 'MEM OK$'
MEM_FAIL_MSG:
            DB 'MEM FAIL$'

            END TEST_MEM
