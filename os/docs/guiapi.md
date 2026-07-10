# GUI API

The CPMX GUI API is a text-mode interface for CP/M-class machines. Programs can
use it to draw screens, menus, dialogs, forms, status bars, and basic widgets.

## Assembly Files

- `os/guiapi/services.inc` defines service numbers.
- `os/guiapi/events.inc` defines event codes.
- `os/guiapi/widgets.inc` defines widget type numbers.
- `os/guiapi/jump-table.asm` exposes direct API jumps.
- `os/guiapi/syscall-bridge.asm` maps GUI services into the syscall model.
- `os/ui/manager/*.asm` implements the terminal UI manager.

## Host Preview

Run:

```powershell
node tools/preview-ui.js main
```

Or generate all text previews:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-ui-preview.ps1
```
