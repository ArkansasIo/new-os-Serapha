; CP/M BDOS helper routines.
; Requires cpm.inc.

BDOS_CALL:  CALL BDOS
            RET

BDOS_PRINT_STRING:
            MVI C,BDOS_PRINT
            CALL BDOS
            RET

BDOS_EXIT_PROGRAM:
            MVI C,BDOS_EXIT
            CALL BDOS
            RET

BDOS_GET_VERSION:
            MVI C,BDOS_VERSION
            CALL BDOS
            RET
