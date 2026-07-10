; Dialog routines.

GUI_DIALOG_OPEN:    DB 00H

GUI_OPEN_DIALOG:
            MVI A,01H
            STA GUI_DIALOG_OPEN
            LXI D,GUI_DIALOG_TEXT
            CALL CPMX_TTY_WRITE
            XRA A
            RET

GUI_CLOSE_DIALOG:
            XRA A
            STA GUI_DIALOG_OPEN
            CALL GUI_INVALIDATE
            RET

GUI_DIALOG_TEXT:
            DB ESC,'[8;20H','+--------------------------------------+$'
            DB ESC,'[9;20H','| Dialog                               |$'
            DB ESC,'[10;20H','|                                      |$'
            DB ESC,'[11;20H','|  [Enter] OK       [Esc] Cancel       |$'
            DB ESC,'[12;20H','+--------------------------------------+$'
