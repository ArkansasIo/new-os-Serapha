# Build Commands

Build assembly targets:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-asm.ps1
```

Build project-owned binaries:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-my-binaries.ps1
```

Build a clean-room system image:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-system-image.ps1
```

Generate UI previews:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-ui-preview.ps1
```

Build a Windows EXE wrapper from ASM:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-exe-from-asm.ps1 -Source examples/hello.asm -Name hello
```
