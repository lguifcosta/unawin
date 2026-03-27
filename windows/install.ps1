#Requires -Version 5.1
Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Requer privilégio de administrador
if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Error "Execute este script como Administrador."
    exit 1
}

# ── Chocolatey ──────────────────────────────────────────────────────────────
if (-not (Get-Command choco -ErrorAction SilentlyContinue)) {
    Write-Host "Instalando Chocolatey..."
    Set-ExecutionPolicy Bypass -Scope Process -Force
    [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
    Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
    # Recarrega PATH para que 'choco' fique disponível na sessão atual
    $env:PATH = [System.Environment]::GetEnvironmentVariable("PATH", "Machine") + ";" +
                [System.Environment]::GetEnvironmentVariable("PATH", "User")
}

# ── Dependências ─────────────────────────────────────────────────────────────
$deps = @(
    @{ name = "7zip";        check = { Get-Command 7z -ErrorAction SilentlyContinue } },
    @{ name = "windows-adk"; check = { Test-Path "$env:ProgramFiles(x86)\Windows Kits\10\Assessment and Deployment Kit\Deployment Tools\amd64\Oscdimg\oscdimg.exe" } }
)

foreach ($dep in $deps) {
    if (-not (& $dep.check)) {
        Write-Host "Instalando $($dep.name)..."
        choco install $dep.name -y
    } else {
        Write-Host "$($dep.name) ja instalado, pulando."
    }
}

# ── Instala unawin ───────────────────────────────────────────────────────────
$bin  = "$env:USERPROFILE\AppData\Local\Microsoft\WindowsApps"
$dest = Join-Path $bin "unawin.ps1"

Copy-Item "$PSScriptRoot\unawin.ps1" $dest -Force

# Wrapper .cmd para chamar sem digitar 'powershell'
$wrapper = Join-Path $bin "unawin.cmd"
Set-Content $wrapper '@powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0unawin.ps1" %*'

Write-Host ""
Write-Host "Instalado em $dest"
Write-Host "Use: unawin [ISO] -Xml [XML] [-Output saida.iso]"
