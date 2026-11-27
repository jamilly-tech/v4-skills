$ErrorActionPreference = 'Stop'
$here = Split-Path -Parent $MyInvocation.MyCommand.Path
Get-ChildItem $here -Filter 'instalar-*.ps1' | Where-Object { $_.Name -ne 'instalar-TODAS.ps1' } | ForEach-Object { & $_.FullName }
Write-Host 'Todas as skills instaladas.'
