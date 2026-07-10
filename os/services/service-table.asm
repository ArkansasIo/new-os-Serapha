; CPMX high-level service initialization table.

SERVICES_INIT:
            CALL ADMIN_INIT
            CALL CLOCK_INIT
            CALL DIAG_INIT
            CALL FILES_INIT
            CALL LOG_INIT
            CALL PKG_INIT
            CALL SETTINGS_INIT
            CALL USERS_INIT
            RET

SERVICES_RUN_DIAGNOSTICS:
            JMP DIAG_RUN_ALL
