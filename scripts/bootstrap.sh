#!/usr/bin/env bash
set -euo pipefail

chmod +x scripts/*.sh .claude/hooks/*.sh

if [ ! -f .env ] && [ -f .env.example ]; then
  cp .env.example .env
  echo "Created .env from .env.example"
fi

echo "Bootstrap complete. Edit CLAUDE.md and docs/setup.md for this project."
