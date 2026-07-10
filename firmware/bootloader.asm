; Placeholder bootloader for loading CP/M system tracks.
; Replace disk command details after final hardware is selected.

            ORG 0000H

BOOT_START:
            LXI SP,0FFFFH
            ; Load reserved tracks into the CP/M system area here.
            JMP 0000H

            END BOOT_START
