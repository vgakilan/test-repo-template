# Workflow

## Development

1. Create a branch.
2. Make a focused change.
3. Run `bash scripts/verify.sh`.
4. Review the diff.
5. Commit only when ready.

## Claude Code task prompt

```txt
Inspect the repo, make a short plan, implement only the needed change, and run the relevant verification.
```

## Review prompt

```txt
Review this branch for correctness, security, tests, and maintainability. Do not edit files.
```
