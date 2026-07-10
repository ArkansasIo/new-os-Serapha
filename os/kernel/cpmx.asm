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
; INCLUDE os/services/admin/admin.asm
; INCLUDE os/services/clock/clock.asm
; INCLUDE os/services/diagnostics/diagnostics.asm
; INCLUDE os/services/files/files.asm
; INCLUDE os/services/logging/logging.asm
; INCLUDE os/services/packages/packages.asm
; INCLUDE os/services/settings/settings.asm
; INCLUDE os/services/users/users.asm
; INCLUDE os/services/service-table.asm
; INCLUDE os/kernel/syscall.asm
; INCLUDE os/kernel/init.asm
; INCLUDE os/guiapi/services.inc
; INCLUDE os/guiapi/events.inc
; INCLUDE os/guiapi/widgets.inc
; INCLUDE os/api/service-functions.inc
; INCLUDE os/ui/manager/gui.asm
; INCLUDE os/ui/manager/screen.asm
; INCLUDE os/ui/manager/menu.asm
; INCLUDE os/ui/manager/status.asm
; INCLUDE os/ui/manager/dialog.asm
; INCLUDE os/ui/manager/form.asm
; INCLUDE os/ui/manager/event.asm
; INCLUDE os/ui/manager/widgets.asm
; INCLUDE os/api/service-dispatch.asm
; INCLUDE os/shell/menu.asm
; INCLUDE os/shell/commands.asm

CPMX_ENTRY:
            CALL CPMX_INIT
            CALL CPMX_MENU_MAIN
            JMP BDOS_EXIT_PROGRAM

            END CPMX_ENTRY
