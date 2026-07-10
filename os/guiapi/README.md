# CPMX GUI API

The CPMX GUI API is a text-mode interface layer for CP/M-class machines. It is
designed for serial terminals and simple character displays, not bitmap windows.

## Concepts

- Screen: full terminal view with a title, menu bar, content area, and status bar.
- Menu: command list with hotkeys.
- Dialog: modal prompt with fields and buttons.
- Form: structured input layout backed by config or database records.
- Event: key, command, focus, refresh, and close notifications.

The assembly API is intentionally small so programs can call it through the
CPMX syscall table or link directly to the UI manager modules.
