#Requires -Version 5.1
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$bin = "$env:USERPROFILE\AppData\Local\Microsoft\WindowsApps"
$dest = Join-Path $bin "unawin.ps1"

Copy-Item "$PSScriptRoot\unawin.ps1" $dest -Force

# Cria wrapper .cmd para chamar sem precisar digitar 'powershell'
$wrapper = Join-Path $bin "unawin.cmd"
Set-Content $wrapper '@powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0unawin.ps1" %*'

Write-Host "Instalado em $dest"
Write-Host "Use: unawin [ISO] -Xml [XML] [-Output saida.iso]"
