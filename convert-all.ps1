$ErrorActionPreference = 'Stop'

$converter = Join-Path $PSScriptRoot 'bin\WarnoEssToWav.exe'
if (-not (Test-Path -LiteralPath $converter)) {
    throw "Converter not found: $converter"
}

& $converter @args
