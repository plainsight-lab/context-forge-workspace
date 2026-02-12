#!/usr/bin/env bash
# Bootstrap script for Context-Forge workspace (macOS/Linux)
# Checks prerequisites and clones sibling repos if needed

set -e

echo "Context-Forge Workspace Bootstrap"
echo "==================================="
echo ""

# Check CMake
echo "Checking for CMake..."
if command -v cmake &> /dev/null; then
  cmake_version=$(cmake --version | head -n 1)
  echo "  Found: $cmake_version"
else
  echo "  ERROR: CMake not found. Please install CMake 3.20+."
  exit 1
fi

# Check .NET SDK
echo "Checking for .NET SDK..."
if command -v dotnet &> /dev/null; then
  dotnet_version=$(dotnet --version)
  echo "  Found: .NET SDK $dotnet_version"
else
  echo "  ERROR: .NET SDK not found. Please install .NET SDK 9.0+."
  exit 1
fi

# Check MAUI workload
echo "Checking for .NET MAUI workload..."
workloads=$(dotnet workload list)
if echo "$workloads" | grep -q "maui"; then
  echo "  Found: .NET MAUI workload installed"
else
  echo "  WARNING: .NET MAUI workload not found."
  echo "  Install with: dotnet workload install maui"
fi

# Check for sibling repos
script_dir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
parent_dir="$(dirname "$script_dir")"
grandparent_dir="$(dirname "$parent_dir")"
core_dir="$grandparent_dir/context-forge-core"
ui_dir="$grandparent_dir/context-forge-ui"

echo ""
echo "Checking for sibling repositories..."

if [ -d "$core_dir" ]; then
  echo "  Found: context-forge-core"
else
  echo "  WARNING: context-forge-core not found at: $core_dir"
  echo "  You can clone it manually or specify the remote URL in this script."
  # TODO: Add git clone command here when remote URL is available
fi

if [ -d "$ui_dir" ]; then
  echo "  Found: context-forge-ui"
else
  echo "  WARNING: context-forge-ui not found at: $ui_dir"
  echo "  You can clone it manually or specify the remote URL in this script."
  # TODO: Add git clone command here when remote URL is available
fi

echo ""
echo "Bootstrap complete!"
echo "Run build scripts from the scripts/ directory to build core and UI."
