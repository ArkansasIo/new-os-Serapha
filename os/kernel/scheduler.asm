; Cooperative scheduler records.
; CP/M itself remains single-tasking; this is for app-level task records.

CPMX_TASK_MAX       EQU 4
CPMX_TASK_SIZE      EQU 8
CPMX_TASKS:         DS CPMX_TASK_MAX * CPMX_TASK_SIZE
CPMX_TASK_CURRENT:  DB 00H

CPMX_SCHED_INIT:
            LXI H,CPMX_TASKS
            LXI B,CPMX_TASK_MAX * CPMX_TASK_SIZE
            XRA A
            CALL MEMSET
            STA CPMX_TASK_CURRENT
            RET

CPMX_SCHED_YIELD:
            LDA CPMX_TASK_CURRENT
            INR A
            CPI CPMX_TASK_MAX
            JC CSY_SAVE
            XRA A
CSY_SAVE:   STA CPMX_TASK_CURRENT
            RET
