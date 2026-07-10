$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
Push-Location $root
try {
    powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-asm.ps1
    node tools/mksysimg.js cpm/system-layout.json build/images/cpmx-system.dsk
}
finally {
    Pop-Location
}
