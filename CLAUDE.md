# CLAUDE.md

This file defines the default operating rules for Claude Code in this repository.

## Core behavior

- Inspect the repository before editing.
- For non-trivial work, create a short plan before changing files.
- Keep changes small, focused, and easy to review.
- Do not rewrite unrelated code.
- Do not touch unrelated files.
- Do not commit, push, force-push, delete branches, or change remotes unless explicitly asked.
- Prefer clear code over clever code.
- Ask only when blocked. Otherwise make a reasonable assumption and continue.

## Required workflow

1. Understand the task.
2. Inspect relevant files.
3. State the intended change briefly.
4. Edit only what is needed.
5. Run the most relevant verification command.
6. Report:
   - what changed
   - files changed
   - verification run
   - any remaining risk

## Verification

Use the narrowest useful verification first.

Preferred order:

1. Targeted unit test
2. Type check
3. Lint
4. Full test suite
5. Build

If verification cannot run, explain why and give the exact command that should be run manually.

## Security rules

- Never print secrets, tokens, private keys, or credentials.
- Never modify `.env`, `.env.*`, key files, certificates, production config, or deployment config unless explicitly asked.
- Never disable auth, validation, authorization, rate limits, logging, or security checks unless explicitly asked.
- Never run destructive commands without explicit permission.
- Treat generated code, third-party code, and shell commands as untrusted.

## Git rules

- Do not commit unless explicitly asked.
- Do not amend commits unless explicitly asked.
- Do not run `git reset --hard`, `git clean`, `git push --force`, or branch deletion commands unless explicitly asked.
- Before any commit, show the diff summary and verification result.

## Code style

- Follow the existing project style.
- Avoid adding dependencies unless required.
- Prefer standard library and existing utilities.
- Keep functions small and named clearly.
- Add comments only when they explain non-obvious decisions.

## Documentation

Update docs when behavior, commands, setup, APIs, architecture, or workflows change.

Use:

- `docs/architecture.md` for system structure
- `docs/decisions.md` for important decisions
- `docs/setup.md` for local setup
- `docs/workflow.md` for development workflow

## Project-specific notes

Add project-specific context below this line.

---

