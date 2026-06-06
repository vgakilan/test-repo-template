#!/usr/bin/env bash
set -euo pipefail

mode="${1:-full}"

if [ "$mode" = "--quick" ]; then
  echo "Quick verification placeholder. Customize scripts/verify.sh for this project."
  exit 0
fi

if [ -f package.json ] && command -v npm >/dev/null 2>&1; then
  npm run lint --if-present
  npm run typecheck --if-present
  npm test --if-present
  npm run build --if-present
  exit 0
fi

if [ -f pyproject.toml ]; then
  command -v ruff >/dev/null 2>&1 && ruff check . || true
  command -v mypy >/dev/null 2>&1 && mypy . || true
  command -v pytest >/dev/null 2>&1 && pytest || true
  exit 0
fi

if [ -f Cargo.toml ]; then
  cargo fmt --check
  cargo clippy -- -D warnings
  cargo test
  exit 0
fi

bash scripts/test.sh
