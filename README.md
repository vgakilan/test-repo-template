# Claude Code Project Template

Reusable base setup for projects using Claude Code.

## What this gives you

- Persistent Claude Code project instructions through `CLAUDE.md`
- Shared `.claude/settings.json`
- Safety hooks for secrets and destructive commands
- Reusable rules for coding, testing, Git, and security
- Custom subagents for review, debugging, testing, and security review
- Reusable skills for planning, implementation, review, and debugging
- Basic docs structure
- Bootstrap and verification scripts

## Use in a new project

```bash
git clone <your-template-repo-url> my-new-project
cd my-new-project
rm -rf .git
git init
bash scripts/bootstrap.sh
```

Then edit:

- `CLAUDE.md`
- `docs/architecture.md`
- `docs/setup.md`
- `scripts/test.sh`
- `scripts/verify.sh`

## Local-only files

Do not commit:

- `.claude/settings.local.json`
- `.env`
- secrets
- keys
- certificates

## Recommended Claude Code usage

Start each substantial task with a scoped request:

```txt
Inspect the repo, make a short plan, implement only the needed change, then run the relevant verification.
```

For risky changes:

```txt
Do not edit yet. Inspect the repo and propose a plan with risks first.
```

For review:

```txt
Review this branch for correctness, security, tests, and maintainability. Do not edit files.
```
