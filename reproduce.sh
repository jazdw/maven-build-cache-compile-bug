#!/bin/bash
set -e

echo "=== Cleaning local build cache ==="
rm -rf ~/.m2/build-cache/*/com.example/

echo ""
echo "=== Step 1: mvn compile (creates compile-only cache entry) ==="
mvn compile
echo ""
echo "Compile succeeded. Cache entry created."

echo ""
echo "=== Step 2: mvn install (should use partial restore, then run jar:jar + shade:shade) ==="
echo "This will fail with: 'Failed to create shaded artifact, project main artifact does not exist.'"
echo ""
mvn install
