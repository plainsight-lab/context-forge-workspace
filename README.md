# Context-Forge Workspace

**Version:** 0.1.0
**License:** Apache 2.0

## Overview

Context-Forge Workspace is a convenience repository for building both Context-Forge Core (C++) and Context-Forge UI (.NET MAUI) together.

This is **not a required dependency**. Each repository (`context-forge-core` and `context-forge-ui`) can be built independently.

The workspace provides:

- Bootstrap scripts to check prerequisites and clone sibling repos
- Build scripts for core and UI
- Unified build commands for convenience

## Repository Structure

The workspace assumes the following directory layout:

```
parent-directory/
  context-forge-core/       (C++ substrate engine)
  context-forge-ui/         (.NET MAUI UI)
  context-forge-workspace/  (this repo)
```

Each repository is independent with its own git history.

## Prerequisites

Before using the workspace, ensure you have:

### Required

- **CMake** 3.20 or later
- **C++17-compatible compiler**:
  - Windows: MSVC 2019+ or clang-cl
  - macOS: Xcode 13+ (Apple Clang) or LLVM Clang 12+
  - Linux: GCC 9+ or Clang 12+
- **.NET SDK 9.0** or later
- **.NET MAUI workload**:
  ```bash
  dotnet workload install maui
  ```

### Platform-Specific

- **Windows**: Windows 10 SDK (10.0.19041.0 or later)
- **macOS**: Xcode 15+ with macOS SDK

## Quick Start

### 1. Bootstrap

Run the bootstrap script to check prerequisites and clone sibling repos (if not already present):

**Windows (PowerShell):**
```powershell
.\tools\bootstrap.ps1
```

**macOS/Linux (Bash):**
```bash
./tools/bootstrap.sh
```

### 2. Build Core

**Windows (PowerShell):**
```powershell
.\scripts\build-core.ps1
```

**macOS/Linux (Bash):**
```bash
./scripts/build-core.sh
```

### 3. Build UI

**Windows (PowerShell):**
```powershell
.\scripts\build-ui.ps1
```

**macOS/Linux (Bash):**
```bash
./scripts/build-ui.sh
```

### 4. Build All

**Windows (PowerShell):**
```powershell
.\scripts\build-all.ps1
```

**macOS/Linux (Bash):**
```bash
./scripts/build-all.sh
```

## Build Outputs

- **Core**: `../context-forge-core/build/`
- **UI**: `../context-forge-ui/src/ContextForge.UI/bin/`

## For More Details

See [docs/workspace.md](docs/workspace.md) for detailed workspace documentation.

## License

Licensed under the Apache License, Version 2.0. See [LICENSE](LICENSE) and [NOTICE](NOTICE).

## Copyright

Copyright (c) 2026 PlainSight Labs
