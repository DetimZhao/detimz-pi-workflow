---
name: detimz-help
description: Explain the workflow and suggest the next skill. Use when the user asks for help, next steps, or a planning, implementation, or completion checklist.
---

# detimz workflow help

Use this as the user-facing entry point. When the user wants planning, route to
`guide`; when an approved spec is ready for autonomous work, route to `run`.
Give a short status-oriented answer. Load [the workflow reference](references/workflow.md)
for detailed routing or checklists.

## Quick routing

- Small, clear request: run `detimz-orchestrator`, which states a derived spec, then verify.
- Large, ambiguous, or unscoped request: use `detimz-wayfinder`.
- Settled map: use `detimz-spec-gen`.
- Accepted executable spec, or clear work with no written one: use `detimz-orchestrator`. It executes a spec when present and derives one from the request when not.
- Interrupted or uncertain state: use `detimz-recover`.
- Apparent completion: use `detimz-verify`, then report the checklist.

Do not create a map or spec merely because help was requested. Inspect the repository and current artifacts first.

## Help response

Report current phase, evidence, one next action, and any exact human decision needed. Do not claim completion from an agent's assertion alone.
