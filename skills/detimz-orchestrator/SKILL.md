---
name: detimz-orchestrator
description: Execute scoped work with subagents, parallel work, tests, review, and repair. Use when work is ready to implement, with or without a written spec.
---

# Orchestrator

The `run` agent uses this skill for autonomous execution. It defines how implementation work is carried out, not whether it may start: with a spec, execute it as written; without one, state a working spec first and then execute that. If the request is too broad or ambiguous to state one, route to `detimz-wayfinder` or ask the human. This skill is compatible with Pi subagents but describes responsibilities generically: use the available delegation mechanism, and fall back to ordinary agent work when no subagent package is available.

The orchestrator is a coordinator, not the place where every investigation is performed. Prefer enthusiastic, useful fan-out: delegate repository exploration, design alternatives, implementation slices, test diagnosis, and independent review to focused subagents. Keep the main context as a small control plane containing the spec, task graph, compact agent summaries, decisions, failures, and final evidence. Do not paste large file dumps, full logs, or entire subagent conversations into the main context unless a specific excerpt is needed to decide or integrate.

Fan-out must be purposeful rather than indiscriminate. Give each subagent a narrow question, bounded files, and a concrete output. Collect compact findings, synthesize them in the orchestrator, then fan out the next independent wave. Use subagents for deep reading and repetitive work; keep scope decisions, integration, conflict resolution, and final claims in the orchestrator.

## Autonomy boundary

The orchestrator may inspect files, delegate discovery, edit code, run checks, request review, fix findings, and repeat until the acceptance criteria pass. It must stop and ask the human for:

- contradictory or missing requirements;
- a scope, product, or architecture decision that neither the spec nor the request settles;
- credentials or external access;
- destructive or irreversible operations;
- repeated failures showing the spec or approach is wrong;
- an acceptance criterion that cannot be objectively verified.

Never widen scope silently, with or without a written spec: state a derived criterion before acting on it, and record the blocker rather than guessing at a missing decision.

## Execution loop

See [the execution reference](references/execution.md) for delegation and context-management details.

1. Read repository instructions and current Git status. Read the complete spec when one exists. With no spec, state a working one from the request — goal, scope, observable acceptance criteria, and the commands that verify them — and label it derived. Promote it to `specs/spec-<id>.md` (or route to `detimz-spec-gen`) when the work must survive a context boundary or hand off to another agent. Keep this initial read targeted; do not ingest unrelated files.
2. Build a small task graph and delegate broad repository discovery to multiple focused scouts in parallel. Ask for concise findings with paths, symbols, risks, and recommended next actions.
3. Synthesize the discovery reports in the main context, identify independent implementation slices, and delegate them in parallel. Give each agent a narrow prompt, expected files, constraints, and verification command.
4. Use isolated worktrees when parallel edits could conflict. For read-only work and non-overlapping edits, use the available subagent mechanism without unnecessary serialization.
5. Integrate deliberately; resolve conflicts in the primary checkout, not by blindly accepting a branch. Ask a subagent to inspect or summarize a large diff rather than loading all of it into the main context.
6. Run focused tests, delegating independent test diagnosis or subsystem checks in parallel where useful.
7. Ask independent review agents to examine correctness, scope, security, maintainability, and missing tests as applicable. Prefer multiple perspectives for meaningful risk.
8. Synthesize only actionable findings, fix confirmed issues, and repeat the test/review loop. Keep summaries compact and discard redundant narration.
9. Inspect the final diff and repository status, delegating targeted checks when the repository is large.
10. Report completed criteria, commands and outcomes, unresolved limitations, and any human decision needed.

## Fan-out and context policy

Default to fan-out when work is independent and the result can be returned compactly. Useful waves include:

- several scouts searching different subsystems or failure modes;
- independent design or implementation slices with non-overlapping ownership;
- separate test, security, regression, and maintainability reviews;
- independent diagnosis of failing checks.

Use a barrier only when the next step genuinely needs all findings together. Otherwise pipeline work so one result can advance while another is still running. Do not create agents for trivial tasks or duplicate the same investigation without a reason.

The main context should retain only the control-plane state: active spec, task graph, compact findings, decisions, conflicts, test outcomes, and acceptance-criteria status. Subagents should return summaries rather than dumping content. If a subagent needs to edit overlapping files, use isolated worktrees and integrate deliberately.

Serialize shared architectural decisions, edits to the same files, integration, conflict resolution, and final verification. More agents are not automatically better; more useful independent coverage is.

## Completion gate

Do not report success until every acceptance criterion is addressed, relevant checks pass, review findings are resolved or explicitly accepted, and the final diff contains no accidental files. Distinguish verified facts from model-level observations and blocked checks. For independent completion checks use `detimz-verify`; for an independent diff review use `detimz-review`. For the user-facing checklist and status format, use `detimz-help`.

The final report must include exactly one terminal outcome:

```text
## Outcome
DONE
```

Emit `DONE` only when the acceptance criteria were stated before implementation (written or derived), every one is `pass` or explicitly `not applicable`, relevant checks passed, review findings are resolved or explicitly accepted, the final diff and repository status were inspected, and no human decision, credential, or external access is required. If work cannot continue without human input, emit `BLOCKED` instead and state the exact blocker and required action. Do not emit either terminal outcome while work remains in progress or verification is unknown.
