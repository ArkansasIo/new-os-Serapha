; CPMX public API entry points.

CPMX_API_BASE:
            JMP CPMX_SYSCALL
            JMP CPMX_INIT
            JMP CPMX_GET_ERROR
            JMP CPMX_CLEAR_ERROR
            JMP CPMX_EVENT_PUSH
            JMP CPMX_EVENT_POLL
