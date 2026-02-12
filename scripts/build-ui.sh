#!/usr/bin/env bash
# Build script for Context-Forge UI (macOS/Linux)

set -e

script_dir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"
parent_dir="$(dirname "$script_dir")"
grandparent_dir="$(dirname "$parent_dir")"
ui_dir="$grandparent_dir/context-forge-ui"

if [ ! -d "$ui_dir" ]; then
  echo "ERROR: context-forge-ui not found at: $ui_dir"
  exit 1
fi

echo "Building Context-Forge UI..."

cd "$ui_dir"

# Restore
echo "Restoring dependencies..."
dotnet restore

# Build
echo "Building..."
dotnet build src/ContextForge.UI/ContextForge.UI.csproj -c Release --no-restore

echo "Context-Forge UI build complete!"
