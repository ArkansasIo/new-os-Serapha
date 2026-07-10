; CPMX file service wrappers over CP/M BDOS.

CPMX_FILE_STUB:
            MVI A,CPMX_ERR_NOT_FOUND
            RET

CPMX_FILE_PRINT_FCB:
            LXI D,FCB
            MVI C,BDOS_PRINT
            CALL BDOS
            RET

CPMX_FILE_SET_DMA:
            MVI C,1AH
            CALL BDOS
            RET
