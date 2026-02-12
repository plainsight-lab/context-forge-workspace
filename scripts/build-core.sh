#!/usr/bin/env bash
# Build script for Context-Forge Core (macOS/Linux)

set -e

script_dir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
parent_dir="$(dirname "$script_dir")"
grandparent_dir="$(dirname "$parent_dir")"
core_dir="$grandparent_dir/context-forge-core"

if [ ! -d "$core_dir" ]; then
  echo "ERROR: context-forge-core not found at: $core_dir"
  exit 1
fi

echo "Building Context-Forge Core..."

# Configure
echo "Configuring CMake..."
cd "$core_dir"
cmake -B build -S . -DCMAKE_BUILD_TYPE=Release

# Build
echo "Building..."
cmake --build build --config Release

# Test
echo "Running tests..."
cd build
ctest -C Release --output-on-failure

echo "Context-Forge Core build complete!"
