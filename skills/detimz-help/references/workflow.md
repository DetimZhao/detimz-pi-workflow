# Workflow reference

## Lifecycle

```text
request
  -> classify
  -> detimz-wayfinder (only if large, ambiguous, or unscoped)
  -> detimz-spec-gen
  -> detimz-orchestrator
  -> detimz-verify / detimz-review / repair loop
  -> completion report
```

This is a loop, not a waterfall. Missing decisions return to Wayfinder; failed checks return to implementation and verification.

## Phase table

| Situation | Action |
|---|---|
| Small and clear | Direct implementation plus verification |
| Large, ambiguous, or unscoped | Read/update `wayfinder/MAP.md` with `detimz-wayfinder` |
| Decisions settled | Generate bounded `specs/spec-<id>.md` with `detimz-spec-gen` |
| Spec executable | Run `detimz-orchestrator` |
| Clear work, no written spec | Run `detimz-orchestrator`; it states a derived spec before acting |
| Interrupted or unexplained partial state | Run `detimz-recover` |
| Implementation appears complete | Run `detimz-verify` and, where useful, `detimz-review` |

`detimz-help` owns this routing. There is no separate process skill: classify the work here, then hand off to the specialized skill.

## Completion checklist

- [ ] Acceptance criteria are addressed.
- [ ] Focused checks pass.
- [ ] Relevant format, lint, type, build, or integration checks pass.
- [ ] Review findings are resolved or explicitly accepted.
- [ ] Final diff is inspected.
- [ ] Accidental and unexplained files are addressed.
- [ ] Blocked or untested criteria are reported.

## Stop conditions

Ask the human when requirements conflict, a product or architecture choice is missing, credentials are required, an operation is destructive, or repeated failures indicate the spec or approach is wrong.
