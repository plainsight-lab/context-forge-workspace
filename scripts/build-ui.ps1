#!/usr/bin/env pwsh
# Build script for Context-Forge UI (Windows/PowerShell)

$ErrorActionPreference = "Stop"

$parentDir = Split-Path -Parent $PSScriptRoot
$uiDir = Join-Path (Split-Path -Parent $parentDir) "context-forge-ui"

if (-not (Test-Path $uiDir)) {
  Write-Host "ERROR: context-forge-ui not found at: $uiDir" -ForegroundColor Red
  exit 1
}

Write-Host "Building Context-Forge UI..." -ForegroundColor Cyan

Push-Location $uiDir

# Restore
Write-Host "Restoring dependencies..." -ForegroundColor Yellow
dotnet restore

# Build
Write-Host "Building..." -ForegroundColor Yellow
dotnet build src/ContextForge.UI/ContextForge.UI.csproj -c Release --no-restore

Pop-Location

Write-Host "Context-Forge UI build complete!" -ForegroundColor Green
