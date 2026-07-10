; CPMX OS composition file.
; Adjust INCLUDE syntax for your assembler.

            ORG 0100H

; INCLUDE asm/include/ascii.inc
; INCLUDE asm/include/cpm.inc
; INCLUDE asm/include/memory.inc
; INCLUDE asm/lib/memory.asm
; INCLUDE asm/lib/string.asm
; INCLUDE asm/lib/console.asm
; INCLUDE os/api/services.inc
; INCLUDE os/kernel/errors.asm
; INCLUDE os/kernel/memory.asm
; INCLUDE os/kernel/process.asm
; INCLUDE os/kernel/device.asm
; INCLUDE os/kernel/file.asm
; INCLUDE os/kernel/config.asm
; INCLUDE os/kernel/event.asm
; INCLUDE os/kernel/scheduler.asm
; INCLUDE os/kernel/vfs.asm
; INCLUDE os/kernel/tty.asm
; INCLUDE os/kernel/ipc.asm
; INCLUDE os/kernel/security.asm
; INCLUDE os/kernel/syscall.asm
; INCLUDE os/kernel/init.asm
; INCLUDE os/shell/menu.asm
; INCLUDE os/shell/commands.asm

CPMX_ENTRY:
            CALL CPMX_INIT
            CALL CPMX_MENU_MAIN
            JMP BDOS_EXIT_PROGRAM

            END CPMX_ENTRY
