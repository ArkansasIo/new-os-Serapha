; CPMX memory block registry.
; This tracks simple fixed-size blocks in high memory.

CPMX_MEM_BASE       EQU 9000H
CPMX_MEM_BLOCK_SIZE EQU 0100H
CPMX_MEM_BLOCKS     EQU 16

CPMX_MEM_MAP:       DS CPMX_MEM_BLOCKS

CPMX_MEM_INIT:
            LXI H,CPMX_MEM_MAP
            LXI B,CPMX_MEM_BLOCKS
            XRA A
            CALL MEMSET
            RET

; Out: HL = block address, A = status
CPMX_MEM_ALLOC:
            LXI H,CPMX_MEM_MAP
            MVI B,CPMX_MEM_BLOCKS
            MVI C,00H
CMA_SCAN:   MOV A,B
            ORA A
            JZ CMA_NONE
            MOV A,M
            ORA A
            JZ CMA_FOUND
            INX H
            INR C
            DCR B
            JMP CMA_SCAN
CMA_FOUND:  MVI M,01H
            LXI H,CPMX_MEM_BASE
CMA_ADDR:   MOV A,C
            ORA A
            JZ CMA_DONE
            LXI D,CPMX_MEM_BLOCK_SIZE
            DAD D
            DCR C
            JMP CMA_ADDR
CMA_DONE:   XRA A
            RET
CMA_NONE:   MVI A,CPMX_ERR_NO_MEMORY
            RET

; In: HL = block address
CPMX_MEM_FREE:
            XRA A
            RET
