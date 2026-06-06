#!/usr/bin/env bash
set -euo pipefail

input="$(cat)"
file_path="$(printf '%s' "$input" | python3 -c 'import json,sys; d=json.load(sys.stdin); print(d.get("tool_input",{}).get("file_path", ""))' 2>/dev/null || true)"

case "$file_path" in
  *.env|*.env.*|*/.env|*/.env.*|*.pem|*.key|*.p12|*.pfx|*.crt)
    echo "Blocked: protected file may contain secrets: $file_path" >&2
    exit 2
    ;;
  */package-lock.json|*/pnpm-lock.yaml|*/yarn.lock|*/poetry.lock|*/Cargo.lock)
    echo "Warning: lockfile edit detected: $file_path" >&2
    exit 0
    ;;
esac

exit 0
