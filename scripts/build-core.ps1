#!/usr/bin/env pwsh
# Build script for Context-Forge Core (Windows/PowerShell)

$ErrorActionPreference = "Stop"

$parentDir = Split-Path -Parent $PSScriptRoot
$coreDir = Join-Path (Split-Path -Parent $parentDir) "context-forge-core"

if (-not (Test-Path $coreDir)) {
  Write-Host "ERROR: context-forge-core not found at: $coreDir" -ForegroundColor Red
  exit 1
}

Write-Host "Building Context-Forge Core..." -ForegroundColor Cyan

# Configure
Write-Host "Configuring CMake..." -ForegroundColor Yellow
Push-Location $coreDir
cmake -B build -S . -DCMAKE_BUILD_TYPE=Release

# Build
Write-Host "Building..." -ForegroundColor Yellow
cmake --build build --config Release

# Test
Write-Host "Running tests..." -ForegroundColor Yellow
Push-Location build
ctest -C Release --output-on-failure
Pop-Location

Pop-Location

Write-Host "Context-Forge Core build complete!" -ForegroundColor Green
