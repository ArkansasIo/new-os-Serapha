; CPMX logging service.

LOG_BUFFER_SIZE     EQU 128
LOG_BUFFER:         DS LOG_BUFFER_SIZE
LOG_WRITE_POS:      DB 00H

LOG_INIT:
            LXI H,LOG_BUFFER
            LXI B,LOG_BUFFER_SIZE
            XRA A
            CALL MEMSET
            STA LOG_WRITE_POS
            RET

LOG_WRITE:
            ; DE = '$'-terminated message for now.
            CALL BDOS_PRINT_STRING
            XRA A
            RET

LOG_ERROR:
            LXI D,LOG_ERROR_PREFIX
            CALL BDOS_PRINT_STRING
            RET

LOG_ERROR_PREFIX:
            DB 'ERROR: $'
