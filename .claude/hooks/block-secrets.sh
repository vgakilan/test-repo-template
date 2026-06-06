#!/usr/bin/env bash
set -euo pipefail

# Lightweight staged/worktree secret scan. Replace or extend with gitleaks/trufflehog if available.
patterns='(AKIA[0-9A-Z]{16}|-----BEGIN (RSA |EC |OPENSSH |DSA )?PRIVATE KEY-----|xox[baprs]-[A-Za-z0-9-]+|ghp_[A-Za-z0-9]{36}|sk-[A-Za-z0-9]{20,})'

if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  if git grep -I -n -E "$patterns" -- ':!*.md' ':!docs/*' >/tmp/claude-secret-scan.txt 2>/dev/null; then
    echo "Potential secret detected:" >&2
    cat /tmp/claude-secret-scan.txt >&2
    exit 2
  fi
fi

exit 0
