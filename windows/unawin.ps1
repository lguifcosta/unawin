#Requires -Version 5.1
[CmdletBinding()]
param(
    [Parameter(Position = 0)]
    [string]$Input,

    [Alias('x')]
    [string]$Xml,

    [Alias('o')]
    [string]$Output = "output.iso",

    [Alias('h')]
    [switch]$Help
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

if ($Help) {
    Write-Host "uso: unawin.ps1 [arquivo.iso] -Xml arquivo.xml [-Output saida.iso]"
    exit 0
}

if (-not $Input) {
    Write-Error "arquivo ISO nao informado"
    exit 1
}

if (-not $Xml) {
    Write-Error "arquivo XML nao informado"
    exit 1
}

# Resolve caminhos absolutos
$Input  = Resolve-Path $Input  | Select-Object -ExpandProperty Path
$Xml    = Resolve-Path $Xml    | Select-Object -ExpandProperty Path
$Output = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Output)

# Verifica dependencias
function Find-Tool {
    param([string]$Name, [string[]]$Paths = @())
    $found = Get-Command $Name -ErrorAction SilentlyContinue
    if ($found) { return $found.Source }
    foreach ($p in $Paths) {
        if (Test-Path $p) { return $p }
    }
    return $null
}

$7zPaths = @(
    "$env:ProgramFiles\7-Zip\7z.exe",
    "$env:ProgramFiles(x86)\7-Zip\7z.exe"
)
$7z = Find-Tool "7z" $7zPaths
if (-not $7z) {
    Write-Error "7-Zip nao encontrado. Instale em https://www.7-zip.org/"
    exit 1
}

$oscdimgPaths = @(
    "$env:ProgramFiles(x86)\Windows Kits\10\Assessment and Deployment Kit\Deployment Tools\amd64\Oscdimg\oscdimg.exe",
    "$env:ProgramFiles(x86)\Windows Kits\10\Assessment and Deployment Kit\Deployment Tools\x86\Oscdimg\oscdimg.exe"
)
$oscdimg = Find-Tool "oscdimg" $oscdimgPaths
if (-not $oscdimg) {
    Write-Error "oscdimg nao encontrado. Instale o Windows ADK: https://learn.microsoft.com/windows-hardware/get-started/adk-install"
    exit 1
}

$tmpDir = Join-Path $env:TEMP ("unawin_" + [System.IO.Path]::GetRandomFileName())
New-Item -ItemType Directory -Path $tmpDir | Out-Null

try {
    Write-Host "EXTRAINDO ISO"
    & $7z x $Input "-o$tmpDir" | Out-Null

    Write-Host "COPIANDO AUTOUNATTEND"
    Copy-Item $Xml (Join-Path $tmpDir "autounattend.xml") -Force

    Write-Host "CRIANDO ISO"
    $bootData = "2#p0,e,b`"$tmpDir\boot\etfsboot.com`"#pEF,e,b`"$tmpDir\efi\microsoft\boot\efisys.bin`""
    & $oscdimg -m -o -u2 -udfver102 -bootdata:$bootData $tmpDir $Output

    if ($LASTEXITCODE -ne 0) {
        throw "oscdimg falhou com codigo $LASTEXITCODE"
    }

    Write-Host "OK: $Output"
} finally {
    Remove-Item -Recurse -Force $tmpDir -ErrorAction SilentlyContinue
}
