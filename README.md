# detimz Pi Workflow

A standalone collection of Pi skills and workflow agents for personal development.

## Install

From this repository:

```bash
./install.sh
```

The installer registers this repository as a local Pi package in your existing
Pi configuration. It does not install or replace Pi, and it leaves your other
packages and skills untouched.

Agents ship inside the package: `package.json` declares them under
`pi.subagents`, so the `pi-subagents` extension reads `agents/*.md` straight
from this repository. Nothing is copied into `~/.pi/agent/agents/`, the package
always serves its current contents, and an agent file of your own with the same
name takes precedence. The installer prints a note if `pi-subagents` is missing,
since the agents need that extension to load. Declaring them rather than copying
them also means a git-installed package brings its agents along.

This is deliberately not symlink-based: the repository can be cloned or moved
without breaking an existing Pi installation. Re-run the installer after
pulling updates. Start a fresh Pi process, or use `/reload`, after installing.

## Included workflow

```text
detimz-help -> detimz-wayfinder -> detimz-spec-gen
      -> detimz-orchestrator -> detimz-review / detimz-verify
```

The workflow uses local Markdown artifacts when needed:

- `wayfinder/MAP.md`
- `specs/spec-<id>.md`

These files belong to the project being worked on, not this repository.

## Shape

The skills form one spine — `detimz-spec-gen`, `detimz-orchestrator`,
`detimz-verify` — reached from four cold entry points: `detimz-help` (routing),
`detimz-wayfinder` (unscoped work), `detimz-review` (an existing diff), and
`detimz-recover` (interrupted state).

No skill hard-requires the previous artifact. `detimz-orchestrator` executes a
written spec when one exists and otherwise states a derived one — goal, scope,
observable criteria, verification commands — before touching code. `detimz-spec-gen`,
`detimz-verify`, and `detimz-review` likewise fall back to the stated request and
label the basis inferred. The one thing none of them do is widen scope silently.

## Naming

Pi's skill namespace is global and flat: project and user skills load before
package skills, and the first skill to claim a name wins, so a collision drops
the later one. Every skill in this package therefore carries the `detimz-`
prefix, which keeps it from being shadowed by an existing `review`, `verify`,
or `orchestrator` skill.

Agents keep plain role names (`guide`, `run`). They are a separate namespace,
addressed by role rather than by task, and package agents load at the lowest
priority: a `guide.md` of your own overrides this package's copy rather than
colliding with it.

## Contents

- `skills/` — Pi-compatible skills and bundled references
- `agents/` — workflow agents, declared to Pi via `pi.subagents` in `package.json`
- `package.json` — Pi package manifest
- `install.sh` — idempotent installer for an existing Pi installation
