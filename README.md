# detimz Pi Workflow

A standalone collection of Pi skills and workflow agents for personal development.

## Install

From this repository:

```bash
./install.sh
```

The installer registers this repository as a local Pi package in your existing
Pi configuration. It does not install or replace Pi, and it leaves your other
packages and skills untouched. It also copies the two workflow agents into
`~/.pi/agent/agents/` without overwriting conflicting files.

This is deliberately not symlink-based: the repository can be cloned or moved
without breaking an existing Pi installation. Re-run the installer after
pulling updates. Start a fresh Pi process, or use `/reload`, after installing.

## Included workflow

```text
detimz-help -> wayfinder-detimz -> spec-gen -> orchestrator -> review / verify
```

The workflow uses local Markdown artifacts when needed:

- `wayfinder/MAP.md`
- `specs/spec-<id>.md`

These files belong to the project being worked on, not this repository.

The skill is named `wayfinder-detimz` so it does not collide with the stock
`wayfinder` skill; the artifact path stays `wayfinder/MAP.md` so existing maps
keep working.

## Contents

- `skills/` — Pi-compatible skills and bundled references
- `agents/` — workflow agents for guided planning and autonomous execution
- `package.json` — Pi package manifest
- `install.sh` — idempotent installer for an existing Pi installation
