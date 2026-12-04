#requires -Version 5.1
<#
  Build the Windows installer (electron-builder / NSIS).
  Usage: .\scripts\build-windows.ps1 [-Src <source dir>] [-Edition standard|professional] [-SkipHelper]
  -Edition professional builds the upstream full-kvm edition (TwinDesk Professional): it needs the
  helper agent plus windows\fullkvm\bin (twindesk-fullkvm.exe and TwinDeskUnlock.dll, the latter needs
  the MSVC C++ toolchain), so do not combine it with -SkipHelper.
  The iOS signing helpers (ios-signer / ios-control, Rust) are optional: upstream build.js only prints
  a note when they are missing, so a machine that cannot fetch cargo crates still builds an installer.
#>
[CmdletBinding()]
param(
  [string]$Src = '',
  [ValidateSet('standard', 'professional')]
  [string]$Edition = 'standard',
  [switch]$SkipHelper,
  [string]$NpmRegistry = 'https://registry.npmmirror.com',
  [string]$ElectronMirror = 'https://npmmirror.com/mirrors/electron/'
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
if (-not $Src) {
  $latest = Get-ChildItem (Join-Path $root 'build\src') -Directory -Filter 'TwinDesk-*' |
            Sort-Object LastWriteTime -Descending | Select-Object -First 1
  if (-not $latest) { throw 'No source tree found; run fetch-upstream.ps1 first.' }
  $Src = $latest.FullName
}

$win = Join-Path $Src 'windows'
$ver = (Get-Content (Join-Path $win 'package.json') -Raw -Encoding UTF8 | ConvertFrom-Json).version
Write-Host "Source: $Src  version: $ver  edition: $Edition"

$env:ELECTRON_MIRROR     = $ElectronMirror
$env:npm_config_registry = $NpmRegistry
$env:CSC_IDENTITY_AUTO_DISCOVERY = 'false'
# Upstream's installer/build.js switches on TWINDESK_EDITION === 'full-kvm'.
$env:TWINDESK_EDITION = if ($Edition -eq 'professional') { 'full-kvm' } else { '' }
if ($SkipHelper) { $env:TWINDESK_SKIP_HELPER_BUILD = '1' }

Push-Location $win
try {
  if (-not (Test-Path 'node_modules')) {
    npm install --no-audit --no-fund
    if ($LASTEXITCODE -ne 0) { throw "npm install failed: $LASTEXITCODE" }
  }
  npm run dist
  if ($LASTEXITCODE -ne 0) { throw "build failed: $LASTEXITCODE" }
} finally {
  Pop-Location
}

$dist = Join-Path $win 'dist'
if ($Edition -eq 'professional') {
  $setup  = Get-ChildItem $dist -Filter "TwinDesk-FullKVM-Setup-$ver*.exe" -ErrorAction SilentlyContinue |
            Where-Object { $_.Name -notmatch 'arm64' } | Select-Object -First 1
  $target = Join-Path $dist "TwinDesk-FullKVM-Setup-$ver-zh-CN.exe"
} else {
  $setup  = Get-ChildItem $dist -Filter "TwinDesk-Setup-$ver.exe" -ErrorAction SilentlyContinue |
            Where-Object { $_.Name -notmatch 'arm64|portable|FullKVM' } | Select-Object -First 1
  $target = Join-Path $dist "TwinDesk-Setup-$ver-zh-CN.exe"
}
if (-not $setup) { throw "Installer for edition '$Edition' not found in dist." }

Copy-Item $setup.FullName $target -Force
$hash = (Get-FileHash $target -Algorithm SHA256).Hash
Write-Host ("Done: {0}  {1:N2} MB  SHA256 {2}" -f $target, ((Get-Item $target).Length / 1MB), $hash)
return $target
