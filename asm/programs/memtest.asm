; Standalone ROM/RAM memory test.

            ORG 0100H

TEST_START: LXI H,0200H
            LXI B,0100H
            MVI A,55H
            CALL MEMSET
            LXI H,0200H
            LXI B,0100H
MT_LOOP:    MOV A,M
            CPI 55H
            JNZ MT_FAIL
            INX H
            DCX B
            MOV A,B
            ORA C
            JNZ MT_LOOP
            LXI D,MT_OK_MSG
            CALL BDOS_PRINT_STRING
            JMP BDOS_EXIT_PROGRAM
MT_FAIL:    LXI D,MT_FAIL_MSG
            CALL BDOS_PRINT_STRING
            JMP BDOS_EXIT_PROGRAM

MT_OK_MSG:  DB 'MEMTEST OK$'
MT_FAIL_MSG:DB 'MEMTEST FAIL$'

            END TEST_START
