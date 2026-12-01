---
name: detimz-spec-gen
description: Generate an implementation spec from settled decisions. Use when work is scoped and ready for agent handoff.
---

# Specification generation

The `guide` agent uses this skill to turn settled decisions into executable
handoffs. Read `wayfinder/MAP.md` when it exists; do not invent missing requirements. If the request is large or ambiguous and has no sufficient map, stop and route to `detimz-wayfinder`.

A single continuous run does not need this file: `detimz-orchestrator` derives a working spec in context. Write one when the work must survive a context boundary, be approved before implementation, or hand off to another agent.

## Output

Create `specs/spec-<id>.md`, where `<id>` is short, stable, and unique. Keep each spec small enough for one implementation agent or one tightly coordinated group. Generate multiple specs only when their boundaries and dependencies are genuinely clear.

Use [the spec format reference](references/spec-format.md) for the standard structure:

```markdown
# Specification: <title>

## Purpose
<why this work exists>

## Scope
### In scope
- ...

### Out of scope
- ...

## Context and decisions
- <decision and source in MAP.md>

## Requirements
- ...

## Acceptance criteria
- [ ] observable criterion

## Verification
- <exact tests, commands, fixtures, or inspection steps>

## Handoff
- Dependencies: ...
- Suggested parallel work: ...
- Stop and ask the human if: ...
```

## Rules

- Every acceptance criterion must be observable and testable where possible.
- Include failure behavior, boundaries, and non-goals, not just the happy path.
- Preserve the map's decisions; do not silently broaden or reinterpret scope.
- If implementation exposes a missing decision, record the blocker and return to Wayfinder rather than editing the spec silently.
- Do not include speculative tasks merely because they might be useful.
- Prefer one agent-sized deliverable over a broad roadmap.

Before handing off, check that the spec identifies the files or subsystem likely to change, the verification method, and the exact conditions under which the agent must stop.
