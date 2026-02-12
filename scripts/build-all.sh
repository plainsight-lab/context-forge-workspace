#!/usr/bin/env bash
# Build all Context-Forge components (macOS/Linux)

set -e

script_dir="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"

echo "Building all Context-Forge components..."
echo "========================================="
echo ""

# Build core
"$script_dir/build-core.sh"

echo ""

# Build UI
"$script_dir/build-ui.sh"

echo ""
echo "All components built successfully!"
