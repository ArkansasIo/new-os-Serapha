; CPMX subkernel initialization.

CPMX_INIT:
            CALL CPMX_CLEAR_ERROR
            CALL CPMX_MEM_INIT
            CALL CPMX_PROC_INIT
            CALL CPMX_DEV_INIT
            CALL CPMX_CFG_INIT
            CALL CPMX_EVENT_INIT
            CALL CPMX_SCHED_INIT
            CALL CPMX_TTY_INIT
            CALL SERVICES_INIT
            RET
