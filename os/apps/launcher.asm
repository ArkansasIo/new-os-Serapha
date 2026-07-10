; CPMX app launcher.

APP_LAUNCH:
            ; A = app id.
            CPI 00H
            JZ FILEMAN_MAIN
            CPI 01H
            JZ DBTOOL_MAIN
            CPI 02H
            JZ SHEET_MAIN
            CPI 03H
            JZ SETTINGS_MAIN
            CPI 04H
            JZ UIDEMO_MAIN
            MVI A,CPMX_ERR_NOT_FOUND
            RET
