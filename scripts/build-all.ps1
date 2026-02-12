#!/usr/bin/env pwsh
# Build all Context-Forge components (Windows/PowerShell)

$ErrorActionPreference = "Stop"

Write-Host "Building all Context-Forge components..." -ForegroundColor Cyan
Write-Host "=========================================`n" -ForegroundColor Cyan

# Build core
& "$PSScriptRoot\build-core.ps1"

Write-Host ""

# Build UI
& "$PSScriptRoot\build-ui.ps1"

Write-Host "`nAll components built successfully!" -ForegroundColor Green
