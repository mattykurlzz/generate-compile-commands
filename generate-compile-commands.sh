#!/bin/bash
# Helper script to generate compile_commands.json using the clangd toolchain.
# Usage: ./generate-compile-commands.sh /path/to/project [build_dir_name]
#   - project path: root of your CMake project (containing CMakeLists.txt)
#   - build_dir_name: optional, defaults to "build-compile-commands"

set -euo pipefail

if [ $# -lt 1 ]; then
    echo "Usage: $0 <project-root> [build-dir-name]"
    exit 1
fi

PROJECT_ROOT=$(realpath "$1")
BUILD_DIR_NAME="${2:-build-compile-commands}"
BUILD_DIR="$PROJECT_ROOT/$BUILD_DIR_NAME"

# Locate the clangd toolchain (assumes this script lives next to the toolchain files)
SCRIPT_DIR=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" &> /dev/null && pwd)
TOOLCHAIN_FILE="$SCRIPT_DIR/toolchain-riscv64-clangd.cmake"

if [ ! -f "$TOOLCHAIN_FILE" ]; then
    echo "Error: clangd toolchain not found at $TOOLCHAIN_FILE"
    exit 1
fi

echo "Generating compile_commands.json in $BUILD_DIR"
mkdir -p "$BUILD_DIR"
cd "$BUILD_DIR"

cmake -DCMAKE_TOOLCHAIN_FILE="$TOOLCHAIN_FILE" \
      -DCMAKE_EXPORT_COMPILE_COMMANDS=ON \
      "$PROJECT_ROOT"

# Copy the generated database to the project root
if [ -f "compile_commands.json" ]; then
    cp compile_commands.json "$PROJECT_ROOT/"
    echo "compile_commands.json copied to $PROJECT_ROOT/"
else
    echo "Error: compile_commands.json was not generated."
    exit 1
fi

# Optional: clean up build directory (uncomment next line if you want to remove it)
# rm -rf "$BUILD_DIR"
