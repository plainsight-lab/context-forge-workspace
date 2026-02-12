# Context-Forge Workspace Documentation

## Purpose

The Context-Forge Workspace repository provides convenience tooling for building both Context-Forge Core (C++) and Context-Forge UI (.NET MAUI) in a unified workflow.

## Not a Monorepo

This is **not a monorepo**. Each component (`context-forge-core`, `context-forge-ui`) is a separate git repository with its own history, versioning, and release cycle.

The workspace repo:

- Does not include the other repos as submodules
- Does not enforce a specific directory layout
- Provides scripts that **assume** sibling directories exist
- Can be ignored entirely if you prefer to build components independently

## Directory Layout

Expected layout:

```
parent-directory/
  context-forge-core/
    CMakeLists.txt
    include/
    src/
    tests/
    ...

  context-forge-ui/
    src/
    interop/
    ...

  context-forge-workspace/
    tools/
      bootstrap.ps1
      bootstrap.sh
    scripts/
      build-core.ps1
      build-core.sh
      build-ui.ps1
      build-ui.sh
      build-all.ps1
      build-all.sh
    ...
```

## Bootstrap Scripts

Location: `tools/`

### `bootstrap.ps1` (Windows)

Checks for:

- CMake
- .NET SDK
- .NET MAUI workload
- Sibling repositories

Usage:

```powershell
.\tools\bootstrap.ps1
```

### `bootstrap.sh` (macOS/Linux)

Same checks as Windows version.

Usage:

```bash
./tools/bootstrap.sh
```

## Build Scripts

Location: `scripts/`

### Core Build

**Windows:**
```powershell
.\scripts\build-core.ps1
```

**macOS/Linux:**
```bash
./scripts/build-core.sh
```

What it does:

1. Configure CMake (out-of-source build in `context-forge-core/build/`)
2. Build in Release configuration
3. Run tests via CTest

### UI Build

**Windows:**
```powershell
.\scripts\build-ui.ps1
```

**macOS/Linux:**
```bash
./scripts/build-ui.sh
```

What it does:

1. Restore .NET dependencies
2. Build MAUI app in Release configuration

### Build All

**Windows:**
```powershell
.\scripts\build-all.ps1
```

**macOS/Linux:**
```bash
./scripts/build-all.sh
```

Runs both core and UI builds sequentially.

## Build Outputs

After building:

- **Core library**: `../context-forge-core/build/libcontext_forge_core.a` (or `.lib` on Windows)
- **Core tests**: `../context-forge-core/build/tests/version_smoke_test`
- **UI binaries**: `../context-forge-ui/src/ContextForge.UI/bin/Release/`

## Customization

To customize for your environment:

1. **Remote URLs**: Edit `tools/bootstrap.*` to add git clone commands with your remote URLs
2. **Build options**: Modify `scripts/build-*` to add CMake options or .NET build flags
3. **Directory layout**: Adjust path logic in scripts if using a different layout

## Prerequisites

See the main [README.md](../README.md) for full prerequisite list.

## Alternatives

If you don't want to use the workspace:

- Clone each repo independently
- Build each repo using its own build instructions (see each repo's README.md)
- Use your own build orchestration (Make, Ninja, custom scripts, CI, etc.)

The workspace is **optional** and provided for convenience only.
