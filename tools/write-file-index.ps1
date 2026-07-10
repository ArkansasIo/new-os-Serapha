$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$out = Join-Path $root "docs\generated-file-index.md"

Push-Location $root
try {
    $files = Get-ChildItem -Recurse -File |
        Where-Object {
            $_.FullName -notlike "*\.git\*" -and
            $_.FullName -notlike "*\build\*" -and
            $_.FullName -notlike "*\output\*" -and
            $_.FullName -notlike "*\.idea\workspace.xml"
        } |
        Sort-Object FullName

    $lines = @("# Generated File Index", "")
    foreach ($file in $files) {
        $relative = Resolve-Path -Relative $file.FullName
        $lines += "- `$relative` ($($file.Length) bytes)"
    }

    $lines | Set-Content -Encoding ASCII $out
    Get-Item $out | Select-Object FullName, Length
}
finally {
    Pop-Location
}
