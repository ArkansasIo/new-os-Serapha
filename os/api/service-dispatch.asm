; CPMX high-level service function dispatcher.
; In: C = function number.

SERVICE_DISPATCH:
            MOV A,C
            CPI FUNC_ADMIN_SHOW_SYSTEM
            JZ ADMIN_SHOW_SYSTEM
            CPI FUNC_ADMIN_RELOAD_CONFIG
            JZ ADMIN_RELOAD_CONFIG
            CPI FUNC_CLOCK_GET
            JZ CLOCK_GET
            CPI FUNC_CLOCK_SET
            JZ CLOCK_SET
            CPI FUNC_CLOCK_TICK
            JZ CLOCK_TICK
            CPI FUNC_DIAG_RUN_ALL
            JZ DIAG_RUN_ALL
            CPI FUNC_DIAG_MEMORY
            JZ DIAG_MEMORY
            CPI FUNC_DIAG_DEVICES
            JZ DIAG_DEVICES
            CPI FUNC_DIAG_DISK
            JZ DIAG_DISK
            CPI FUNC_FILES_LIST
            JZ FILES_LIST
            CPI FUNC_FILES_COPY
            JZ FILES_COPY
            CPI FUNC_FILES_DELETE
            JZ FILES_DELETE
            CPI FUNC_FILES_RENAME
            JZ FILES_RENAME
            CPI FUNC_LOG_WRITE
            JZ LOG_WRITE
            CPI FUNC_LOG_ERROR
            JZ LOG_ERROR
            CPI FUNC_PKG_LIST
            JZ PKG_LIST
            CPI FUNC_PKG_FIND
            JZ PKG_FIND
            CPI FUNC_PKG_LAUNCH
            JZ PKG_LAUNCH
            CPI FUNC_SETTINGS_SHOW
            JZ SETTINGS_SHOW
            CPI FUNC_SETTINGS_SAVE
            JZ SETTINGS_SAVE
            CPI FUNC_SETTINGS_DEFAULTS
            JZ SETTINGS_LOAD_DEFAULTS
            CPI FUNC_USERS_CURRENT
            JZ USERS_CURRENT
            CPI FUNC_USERS_SET
            JZ USERS_SET
            CPI FUNC_USERS_REQUIRE_ADMIN
            JZ USERS_REQUIRE_ADMIN
            MVI A,CPMX_ERR_BAD_SERVICE
            RET
