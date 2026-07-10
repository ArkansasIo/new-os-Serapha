; Bridge GUI services into the CPMX syscall model.
; In: C = GUI service number.

GUI_SYSCALL:
            MOV A,C
            CPI GUI_SVC_INIT
            JC GUI_BAD_SERVICE
            CPI GUI_SVC_INVALIDATE+1
            JNC GUI_BAD_SERVICE
            SUI GUI_SVC_INIT
            LXI H,GUI_DISPATCH_TABLE
            ADD A
            MOV E,A
            MVI D,00H
            DAD D
            MOV E,M
            INX H
            MOV D,M
            XCHG
            PCHL

GUI_BAD_SERVICE:
            MVI A,CPMX_ERR_BAD_SERVICE
            RET

GUI_DISPATCH_TABLE:
            DW GUI_INIT
            DW GUI_CLEAR
            DW GUI_DRAW_SCREEN
            DW GUI_DRAW_MENU
            DW GUI_DRAW_STATUS
            DW GUI_OPEN_DIALOG
            DW GUI_CLOSE_DIALOG
            DW GUI_READ_EVENT
            DW GUI_SET_FOCUS
            DW GUI_GET_FOCUS
            DW GUI_SET_THEME
            DW GUI_INVALIDATE
