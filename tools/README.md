# Tools

Host-side utilities:

- `mkfs.py` creates blank CP/M-style disk images.
- `asm8080.js` assembles the small supported 8080 source subset used by the standalone targets.
- `mksysimg.js` composes a CP/M-style system disk image from project-owned binaries and optional local components.
- `build-asm.ps1` builds standalone assembly targets.
- `build-system-image.ps1` builds assembly targets and then creates `build/images/cpmx-system.dsk`.
- `build-my-binaries.ps1` creates the project-owned binary package under `my-binaries/`.
- `run-com.js` runs the small CP/M `.COM` examples with minimal BDOS emulation.
- `build-exe-from-asm.ps1` assembles an ASM source and embeds the result in a Windows `.exe` runner under `output/exe/`.
- `preview-ui.js` renders CPMX `.ui` layout files as terminal previews.
- `build-ui-preview.ps1` writes all UI screen previews to `output/ui/`.
- `write-file-index.ps1` writes `docs/generated-file-index.md`.

Planned utilities:

- ROM image packer.
- Intel HEX converter.
- CP/M boot-track builder.
- Disk directory inspector.
