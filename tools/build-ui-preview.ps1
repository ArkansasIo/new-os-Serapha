$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$out = Join-Path $root "output\ui"

Push-Location $root
try {
    New-Item -ItemType Directory -Force -Path $out | Out-Null
    $screens = @("main", "files", "database", "spreadsheet", "settings", "help", "processes")
    foreach ($screen in $screens) {
        node tools/preview-ui.js $screen | Set-Content -Encoding ASCII (Join-Path $out "$screen.txt")
    }
    Get-ChildItem $out -File | Select-Object FullName, Length
}
finally {
    Pop-Location
}
