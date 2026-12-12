# Copy a validated Celia_filament.glb into both platform ship paths.
#
# Usage:
#   .\tool\sync_celia_glb.ps1                          # uses existing Android copy as source
#   .\tool\sync_celia_glb.ps1 -Source path\to\new.glb  # after a fresh VRM→GLB export
#
# Always run tool/validate_celia_glb.py after this.

param(
    [string]$Source = ""
)

$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $PSScriptRoot
$Android = Join-Path $Root "android\app\src\main\assets\avatars\Celia_filament.glb"
$Ios = Join-Path $Root "ios\Runner\Celia_filament.glb"

if (-not $Source) {
    if (-not (Test-Path $Android)) {
        throw "No -Source given and Android GLB missing: $Android"
    }
    $Source = $Android
}

if (-not (Test-Path $Source)) {
    throw "Source GLB not found: $Source"
}

$AndroidDir = Split-Path -Parent $Android
if (-not (Test-Path $AndroidDir)) {
    New-Item -ItemType Directory -Path $AndroidDir | Out-Null
}

Write-Host "Source: $Source"
$srcFull = [System.IO.Path]::GetFullPath($Source)
$androidFull = [System.IO.Path]::GetFullPath($Android)
if ($srcFull -ne $androidFull) {
    Copy-Item -Force $Source $Android
    Write-Host "Wrote: $Android"
} else {
    Write-Host "Android already at source: $Android"
}
Copy-Item -Force $Source $Ios
Write-Host "Wrote: $Ios"

$env:PYTHONIOENCODING = "utf-8"
python (Join-Path $Root "tool\validate_celia_glb.py")
if ($LASTEXITCODE -ne 0) {
    throw "Validation failed after sync"
}
Write-Host "Sync + validation OK"
