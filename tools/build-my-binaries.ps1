$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$out = Join-Path $root "my-binaries"
$manifestDir = Join-Path $out "manifests"

Push-Location $root
try {
    New-Item -ItemType Directory -Force -Path `
        (Join-Path $out "firmware"), `
        (Join-Path $out "cpm"), `
        (Join-Path $out "programs"), `
        (Join-Path $out "images"), `
        $manifestDir | Out-Null

    node tools/asm8080.js firmware/monitor.asm my-binaries/firmware/monitor.bin
    node tools/asm8080.js cpm/bios.asm my-binaries/cpm/bios.bin
    node tools/asm8080.js examples/hello.asm my-binaries/programs/hello.com
    node tools/asm8080.js examples/echo.asm my-binaries/programs/echo.com

    node tools/mksysimg.js cpm/my-system-layout.json my-binaries/images/cpmx-system.dsk

    $files = Get-ChildItem $out -Recurse -File |
        Where-Object { $_.FullName -notlike "*\manifests\*" } |
        Sort-Object FullName |
        ForEach-Object {
            [PSCustomObject]@{
                path = Resolve-Path -Relative $_.FullName
                bytes = $_.Length
                sha256 = (Get-FileHash $_.FullName -Algorithm SHA256).Hash.ToLowerInvariant()
            }
        }

    $files | ConvertTo-Json -Depth 4 | Set-Content -Encoding ASCII (Join-Path $manifestDir "sha256.json")

    $lines = foreach ($file in $files) {
        "$($file.sha256)  $($file.path)"
    }
    $lines | Set-Content -Encoding ASCII (Join-Path $manifestDir "sha256.txt")

    "Built project-owned binaries in my-binaries/"
}
finally {
    Pop-Location
}
