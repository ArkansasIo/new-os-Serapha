$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$assembler = Join-Path $root "tools\asm8080.js"
$build = Join-Path $root "build"

$targets = @(
    @{ Source = "firmware\monitor.asm"; Output = "build\firmware\monitor.bin" },
    @{ Source = "examples\hello.asm"; Output = "build\examples\hello.com" },
    @{ Source = "examples\echo.asm"; Output = "build\examples\echo.com" },
    @{ Source = "cpm\bios.asm"; Output = "build\cpm\bios.bin" }
)

New-Item -ItemType Directory -Force -Path $build | Out-Null

foreach ($target in $targets) {
    $source = Join-Path $root $target.Source
    $output = Join-Path $root $target.Output
    node $assembler $source $output
}
