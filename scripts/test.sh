#!/usr/bin/env bash
set -euo pipefail

# Adapt this file to your stack.

if [ -f package.json ]; then
  if command -v npm >/dev/null 2>&1; then
    npm test
    exit 0
  fi
fi

if [ -f pyproject.toml ] || [ -d tests ]; then
  if command -v pytest >/dev/null 2>&1; then
    pytest
    exit 0
  fi
fi

if [ -f Cargo.toml ]; then
  cargo test
  exit 0
fi

echo "No test command configured. Edit scripts/test.sh."
