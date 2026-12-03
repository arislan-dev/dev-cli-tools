#!/bin/bash
# Description: Recursively finds and deletes common build directories to free up space.

echo "🧹 Starting cleanup..."

# Define directories to remove
TARGETS=("node_modules" "bin" "obj" ".cache" "dist")

for target in "${TARGETS[@]}"; do
    echo "Looking for $target..."
    find . -name "$target" -type d -prune -exec rm -rf '{}' + -print
done

echo "✅ Cleanup complete!"
