# System Images

This project does not include or recreate Digital Research CP/M CCP or BDOS
binaries.

Use `tools/mksysimg.js` to create a clean-room CP/M-style disk image containing
only project-owned boot code and BIOS code:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-system-image.ps1
```

The default manifest is `cpm/system-layout.json`. It writes:

- `build/firmware/monitor.bin` into reserved system tracks.
- `build/cpm/bios.bin` into reserved system tracks.
- optional locally supplied `vendor/cpm/ccp.bin` and `vendor/cpm/bdos.bin` if
  those files exist.

The `vendor/` folder is ignored by Git so you can keep legally obtained system
components locally without committing them.

To require all optional components, run:

```powershell
node tools/mksysimg.js cpm/system-layout.json build/images/cpmx-system.dsk --strict
```
