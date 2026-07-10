# CPMX Operating Environment

CPMX is a CP/M-compatible operating environment scaffold for this project. It is
not Linux and does not contain Linux source code. It uses a small assembly
subkernel with service categories inspired by larger systems: syscalls, memory,
process records, devices, file services, settings, shell menus, database tables,
and spreadsheet-style records.

## Layout

- `kernel/` - CP/M-facing subkernel assembly modules.
- `api/` - jump tables and service numbers.
- `shell/` - text UI menus and command shell modules.
- `apps/` - bundled applications.
- `database/` - table schemas, record layouts, and SQL-like command routines.
- `spreadsheet/` - workbook, sheet, cell, and formula modules.
- `configs/` - system, user, device, and UI configuration files.
- `ui/` - menu, dialog, form, and screen layout definitions.
- `docs/` - operating environment design notes.

## Subkernel Modules

- `syscall.asm` - service dispatch.
- `memory.asm` - fixed block allocator records.
- `process.asm` - process/control-block records.
- `scheduler.asm` - cooperative task records.
- `vfs.asm` - path abstraction placeholders.
- `tty.asm` - terminal services.
- `ipc.asm` - mailbox messages.
- `security.asm` - permission checks.
- `device.asm` - device registry.
- `file.asm` - CP/M file wrappers.
