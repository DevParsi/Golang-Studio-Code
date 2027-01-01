# GSCode Windows installer build script
# Copyright © Argneshin · Just DevParsi & Coffee
# Website: https://argneshin.ir
#
# Usage (from the repository root, in PowerShell):
#   powershell -ExecutionPolicy Bypass -File windows\build-installer.ps1
#
# What it does:
#   1. Finds Inno Setup (ISCC.exe). Offers to install it with winget if missing.
#   2. Builds gscode.exe with cargo if target\release\gscode.exe does not exist.
#   3. Compiles windows\setup-gscode.iss.
#   4. Verifies target\release\windows-installer\setup-gscode-0.1.0.exe.

$ErrorActionPreference = "Stop"

$RepoRoot = Split-Path -Parent $PSScriptRoot
$IssFile = Join-Path $PSScriptRoot "setup-gscode.iss"
$Version = "0.1.0"
$OutputExe = Join-Path $RepoRoot "target\release\windows-installer\setup-gscode-$Version.exe"
$GscodeExe = Join-Path $RepoRoot "target\release\gscode.exe"
$IconsIco = Join-Path $RepoRoot "assets\gscode\icons\gscode.ico"

Set-Location $RepoRoot

function Find-Iscc {
    $candidates = @()
    $cmd = Get-Command "iscc.exe" -ErrorAction SilentlyContinue
    if ($cmd) { $candidates += $cmd.Source }
    $candidates += @(
        "C:\Program Files (x86)\Inno Setup 6\ISCC.exe",
        "C:\Program Files\Inno Setup 6\ISCC.exe",
        "${env:ProgramFiles(x86)}\Inno Setup 6\ISCC.exe",
        "$env:ProgramFiles\Inno Setup 6\ISCC.exe",
        "$env:LOCALAPPDATA\Programs\Inno Setup 6\ISCC.exe"
    )
    foreach ($path in $candidates) {
        if ($path -and (Test-Path $path)) { return $path }
    }
    return $null
}

# 1. Inno Setup
$Iscc = Find-Iscc
if (-not $Iscc) {
    Write-Host "Inno Setup was not found." -ForegroundColor Yellow
    $winget = Get-Command "winget" -ErrorAction SilentlyContinue
    if ($winget) {
        $answer = Read-Host "Install Inno Setup now with winget (JRSoftware.InnoSetup)? [Y/n]"
        if ($answer -eq "" -or $answer -match "^[Yy]") {
            winget install --id JRSoftware.InnoSetup --accept-source-agreements --accept-package-agreements
        }
    }
    if (-not $winget) {
        Write-Host "winget is not available. Download Inno Setup from https://jrsoftware.org/isdl.php and install it."
    }
    $Iscc = Find-Iscc
    if (-not $Iscc) {
        Write-Host "Inno Setup is still missing. Install it, then run this script again." -ForegroundColor Red
        exit 1
    }
}
Write-Host "Using Inno Setup: $Iscc"

# 2. Icons (optional: setup-gscode.iss skips the icon when it is missing)
if (-not (Test-Path $IconsIco)) {
    Write-Host "Icon files are missing: $IconsIco" -ForegroundColor Yellow
    Write-Host "The installer is built without a custom icon."
    Write-Host "To include it later, generate icons from assets\gscode\logo.*:"
    Write-Host "  bash scripts/generate-icons.sh   (Git Bash / WSL)"
}

# 3. Windows binary
if (-not (Test-Path $GscodeExe)) {
    Write-Host "gscode.exe was not found. Building with cargo..."
    cargo build --release --package gscode
    if ($LASTEXITCODE -ne 0) {
        Write-Host "cargo build failed." -ForegroundColor Red
        exit $LASTEXITCODE
    }
}
if (-not (Test-Path $GscodeExe)) {
    Write-Host "Build finished but $GscodeExe does not exist." -ForegroundColor Red
    exit 1
}

# 4. Build installer
Write-Host "Compiling installer..."
& $Iscc $IssFile
if ($LASTEXITCODE -ne 0) {
    Write-Host "ISCC failed with exit code $LASTEXITCODE." -ForegroundColor Red
    exit $LASTEXITCODE
}

# 5. Verify output
if (-not (Test-Path $OutputExe)) {
    Write-Host "Installer was not created: $OutputExe" -ForegroundColor Red
    exit 1
}
$file = Get-Item $OutputExe
$sizeMb = [math]::Round($file.Length / 1MB, 2)
Write-Host ""
Write-Host "Installer ready:" -ForegroundColor Green
Write-Host "  Path: $($file.FullName)"
Write-Host "  Size: $sizeMb MB ($($file.Length) bytes)"
Write-Host ""
Write-Host "Attach it to the GitHub release:"
Write-Host "  gh release upload v$Version `"$($file.FullName)`""
