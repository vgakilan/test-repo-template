#!/usr/bin/env bash
set -euo pipefail

input="$(cat)"
cmd="$(printf '%s' "$input" | python3 -c 'import json,sys; d=json.load(sys.stdin); print(d.get("tool_input",{}).get("command", ""))' 2>/dev/null || true)"

blocked_patterns=(
  "git push --force"
  "git reset --hard"
  "git clean"
  "rm -rf /"
  "rm -rf .git"
  "chmod -R 777"
  "curl .*\|.*sh"
  "wget .*\|.*sh"
)

for pattern in "${blocked_patterns[@]}"; do
  if [[ "$cmd" =~ $pattern ]]; then
    echo "Blocked dangerous command: $cmd" >&2
    exit 2
  fi
done

exit 0
