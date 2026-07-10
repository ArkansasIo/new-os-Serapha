# My Project Binaries

This folder is for generated binaries created from this repository's own source
files.

Generated outputs are written under:

- `my-binaries/firmware/`
- `my-binaries/cpm/`
- `my-binaries/programs/`
- `my-binaries/images/`
- `my-binaries/manifests/`

Run:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-my-binaries.ps1
```

No Digital Research CP/M CCP or BDOS binaries are generated here. The disk image
contains only project-owned monitor and BIOS binaries unless you supply legal
local components in `vendor/cpm/`.
