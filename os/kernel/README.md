# Subkernel

The subkernel is a compact assembly service layer that can sit above CP/M BDOS
or below custom applications.

Services:

- syscall dispatch
- memory allocation records
- process/control-block records
- device registry
- file service wrappers
- settings service
- event queue
- error handling

This is a scaffold, not a complete multitasking kernel.
