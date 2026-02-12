#!/usr/bin/env pwsh
# Bootstrap script for Context-Forge workspace (Windows/PowerShell)
# Checks prerequisites and clones sibling repos if needed

$ErrorActionPreference = "Stop"

Write-Host "Context-Forge Workspace Bootstrap" -ForegroundColor Cyan
Write-Host "===================================`n" -ForegroundColor Cyan

# Check CMake
Write-Host "Checking for CMake..." -ForegroundColor Yellow
if (Get-Command cmake -ErrorAction SilentlyContinue) {
  $cmakeVersion = (cmake --version | Select-Object -First 1)
  Write-Host "  Found: $cmakeVersion" -ForegroundColor Green
} else {
  Write-Host "  ERROR: CMake not found. Please install CMake 3.20+." -ForegroundColor Red
  exit 1
}

# Check .NET SDK
Write-Host "Checking for .NET SDK..." -ForegroundColor Yellow
if (Get-Command dotnet -ErrorAction SilentlyContinue) {
  $dotnetVersion = (dotnet --version)
  Write-Host "  Found: .NET SDK $dotnetVersion" -ForegroundColor Green
} else {
  Write-Host "  ERROR: .NET SDK not found. Please install .NET SDK 9.0+." -ForegroundColor Red
  exit 1
}

# Check MAUI workload
Write-Host "Checking for .NET MAUI workload..." -ForegroundColor Yellow
$workloads = dotnet workload list
if ($workloads -match "maui") {
  Write-Host "  Found: .NET MAUI workload installed" -ForegroundColor Green
} else {
  Write-Host "  WARNING: .NET MAUI workload not found." -ForegroundColor Yellow
  Write-Host "  Install with: dotnet workload install maui" -ForegroundColor Yellow
}

# Check for sibling repos
$parentDir = Split-Path -Parent $PSScriptRoot
$coreDir = Join-Path (Split-Path -Parent $parentDir) "context-forge-core"
$uiDir = Join-Path (Split-Path -Parent $parentDir) "context-forge-ui"

Write-Host "`nChecking for sibling repositories..." -ForegroundColor Yellow

if (Test-Path $coreDir) {
  Write-Host "  Found: context-forge-core" -ForegroundColor Green
} else {
  Write-Host "  WARNING: context-forge-core not found at: $coreDir" -ForegroundColor Yellow
  Write-Host "  You can clone it manually or specify the remote URL in this script." -ForegroundColor Yellow
  # TODO: Add git clone command here when remote URL is available
}

if (Test-Path $uiDir) {
  Write-Host "  Found: context-forge-ui" -ForegroundColor Green
} else {
  Write-Host "  WARNING: context-forge-ui not found at: $uiDir" -ForegroundColor Yellow
  Write-Host "  You can clone it manually or specify the remote URL in this script." -ForegroundColor Yellow
  # TODO: Add git clone command here when remote URL is available
}

Write-Host "`nBootstrap complete!" -ForegroundColor Green
Write-Host "Run build scripts from the scripts/ directory to build core and UI." -ForegroundColor Cyan
