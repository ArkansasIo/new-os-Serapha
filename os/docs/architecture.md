# CPMX Architecture

CPMX layers a small service environment over CP/M:

1. BIOS handles raw console and disk hardware.
2. BDOS provides CP/M file and console services.
3. CPMX subkernel provides a syscall table, process records, memory records,
   events, settings, and device registry.
4. Shell modules provide menus, submenus, commands, and forms.
5. Applications use CPMX services and CP/M files.

The kernel is intentionally small because CP/M has a single address space and no
hardware memory protection on common 8080/Z80 systems.

## Linux-Like Mapping

CPMX does not implement Linux. The comparable concepts are deliberately small:

- Linux syscalls -> `kernel/syscall.asm`
- Linux VFS -> `kernel/vfs.asm`
- Linux TTY -> `kernel/tty.asm`
- Linux scheduler -> `kernel/scheduler.asm`
- Linux IPC -> `kernel/ipc.asm`
- Linux permissions -> `kernel/security.asm`
