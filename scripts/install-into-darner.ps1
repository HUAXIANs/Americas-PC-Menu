<#
.SYNOPSIS
    Installs Americas-PC-Menu (backend engine, frosted-glass D3D12 HUD, and gamepad handler)
    into any Darner / VIctory-RTX / ReVIctory source checkout.

.PARAMETER DarnerRepo
    Path to the root of a Darner-based repository (must contain Cargo.toml and apps/darner).

.PARAMETER Build
    Optional switch to immediately run `cargo build --release -p darner` after patching.

.EXAMPLE
    .\scripts\install-into-darner.ps1 -DarnerRepo "E:\GTA6\Darner"
    .\scripts\install-into-darner.ps1 -DarnerRepo "E:\GTA6\Darner" -Build
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$DarnerRepo,
    [switch]$Build
)

$ErrorActionPreference = "Stop"

$modRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).ProviderPath
$targetRoot = (Resolve-Path $DarnerRepo).ProviderPath

if (-not (Test-Path (Join-Path $targetRoot "Cargo.toml")) -or -not (Test-Path (Join-Path $targetRoot "apps\darner"))) {
    throw "Target directory does not look like a Darner workspace root: $targetRoot"
}

Write-Host "[1/4] Copying crates/darner-trainer ..." -ForegroundColor Cyan
$dstTrainer = Join-Path $targetRoot "crates\darner-trainer"
if (Test-Path $dstTrainer) { Remove-Item -Recurse -Force $dstTrainer }
Copy-Item -Recurse (Join-Path $modRoot "crates\darner-trainer") $dstTrainer

Write-Host "[2/4] Copying frosted-glass D3D12 HUD (trainer.rs) and gamepad handler (trainer_pad.rs) ..." -ForegroundColor Cyan
Copy-Item -Force (Join-Path $modRoot "frontend\darner-gpu\trainer.rs") (Join-Path $targetRoot "crates\darner-gpu\src\host\trainer.rs")
Copy-Item -Force (Join-Path $modRoot "input\darner-hle\trainer_pad.rs") (Join-Path $targetRoot "crates\darner-hle\src\modules\gameinput\trainer_pad.rs")

Write-Host "[3/4] Applying Darner integration patch ..." -ForegroundColor Cyan
$patchFile = Join-Path $modRoot "patches\darner-integration.patch"
Push-Location $targetRoot
try {
    git apply --check --3way $patchFile 2>$null
    if ($LASTEXITCODE -eq 0) {
        git apply --3way $patchFile
        Write-Host "Patch applied cleanly." -ForegroundColor Green
    } else {
        Write-Host "Direct git apply reported context drift (likely a customized fork). Trying --reject ..." -ForegroundColor Yellow
        git apply --reject --whitespace=nowarn $patchFile
        Write-Host "Applied with .rej files where context differed — review any .rej files before building." -ForegroundColor Yellow
    }

    if ($Build) {
        Write-Host "[4/4] Building release darner.exe ..." -ForegroundColor Cyan
        cargo build --release -p darner
    } else {
        Write-Host "[4/4] Done! Run 'cargo build --release -p darner' inside $targetRoot to compile." -ForegroundColor Green
    }
} finally {
    Pop-Location
}
