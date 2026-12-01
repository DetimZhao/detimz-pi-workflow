---
name: detimz-verify
description: Verify an implementation against its spec and report evidence. Use before handoff, when completion needs an independent check, or when asked to verify a claim that has no written spec.
---

# Verify

The `run` agent may use this skill before completion. Verification is evidence gathering, not an opportunity to expand scope. Read the active spec, repository instructions, and [the verification reference](references/checklist.md). Run the strongest practical checks and map their results to acceptance criteria. With no spec, derive the criteria from the stated request, label them inferred in the report, and reserve `BLOCKED` for criteria that cannot be checked at all.

Do not treat an agent's claim, a passing narrow test, or an unchanged file as proof of overall completion. Report untested criteria and environmental blockers explicitly.

## Terminal outcome

End the verification report with exactly one outcome:

```text
## Outcome
DONE
```

Use `DONE` only when the acceptance criteria were stated before implementation (written or derived), every one is `pass` or explicitly `not applicable`, all relevant checks passed, review findings are resolved or explicitly accepted, the final diff and repository status were inspected, and no human decision, credential, or external access is required. If any criterion is failed, unknown, or blocked, or human input is required, use:

```text
## Outcome
BLOCKED
```

State the exact blocker and required action. Do not emit `DONE` for incomplete or unverifiable work.
