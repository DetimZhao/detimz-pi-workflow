---
name: detimz-recover
description: Reconstruct interrupted or uncertain work from repository evidence. Use after context loss, failed runs, or unclear partial state.
---

# Recover work

The `run` agent uses this skill when execution is interrupted or uncertain.
Reconstruct the current state before acting. This skill is the recovery layer for the whole workflow, not a second implementation process. For a plain status or next-step question use `detimz-help`; this skill exists for state that is interrupted, failed, or unexplained.

## Recovery procedure

Use [the recovery reference](references/recovery.md) for the evidence checklist.

1. Read repository instructions and inspect `git status`, the current branch, and the recent diff.
2. Read `wayfinder/MAP.md` if present and identify the current destination, open decisions, and last settled state.
3. Inspect `specs/` and identify the active spec, its acceptance criteria, dependencies, and handoff notes.
4. Inspect changed files, test output, logs, and generated artifacts. Treat every incomplete command as unknown—not successful.
5. Compare the repository state against the spec and acceptance criteria. Mark each item `verified`, `in progress`, `unknown`, or `blocked`.
6. Choose the smallest safe next action:
   - unresolved planning decision → `detimz-wayfinder`;
   - missing or unclear handoff → `detimz-spec-gen` or human clarification;
   - executable unfinished work → `detimz-orchestrator`;
   - implementation apparently complete → `detimz-verify` and `detimz-review` before reporting done.
7. Continue through the normal orchestrator loop. Do not create duplicate specs, redo verified work, or overwrite unexplained changes.

## Safety rules

- Preserve existing user changes, including changes unrelated to the active spec.
- Ask before discarding, resetting, rebasing, force-updating, or otherwise destructive operations.
- Do not infer ownership of unexplained edits; surface them.
- Fresh processes and rerun checks are the authority after an interruption.
- If evidence conflicts, report the conflict and stop for clarification rather than guessing.

## Recovery report

Summarize:

- active goal/spec;
- verified progress;
- unknown or blocked work;
- unexplained changes;
- exact next action;
- whether human input is required.
