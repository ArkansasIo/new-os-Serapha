; VFS-style path abstraction for CP/M files.

CPMX_PATH_MAX       EQU 32
CPMX_PATH_BUFFER:   DS CPMX_PATH_MAX

CPMX_VFS_NORMALIZE:
            ; HL = source path, DE = output buffer.
            LXI B,CPMX_PATH_MAX
            CALL MEMCPY
            XRA A
            RET

CPMX_VFS_TO_FCB:
            ; Convert CPMX path to CP/M FCB. Placeholder.
            MVI A,CPMX_ERR_NOT_FOUND
            RET
