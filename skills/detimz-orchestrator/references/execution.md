# Execution reference

The main orchestrator context is a control plane, not a shared scratchpad. Subagents should do deep reading and return compact, actionable summaries. Do not paste whole files, logs, or conversations into the main context unless integration requires a small excerpt.

## Agent prompt contract

Every delegated task should state:

- objective and relevant spec section;
- allowed files or subsystem;
- constraints and non-goals;
- expected deliverable;
- verification command;
- whether the agent may edit files.

## Safe parallelism

Parallelize independent discovery, non-overlapping edits, and read-only review. Use isolated worktrees for concurrent edits that could conflict. Integrate in the primary checkout deliberately. Serialize shared decisions, overlapping files, and final verification.

Prefer several focused agents over one broad agent when the work naturally separates. Ask each for a bounded result: relevant paths and symbols, findings, risks, proposed action, and verification status. Use a barrier only when synthesis truly needs every result; otherwise pipeline waves to reduce idle time and keep the control context small.

## Repair loop

After each meaningful change:

1. run the narrowest relevant check;
2. inspect the failure rather than guessing;
3. fix the cause;
4. rerun the check;
5. run broader checks before completion;
6. get an independent review when risk warrants it.

Do not loop indefinitely. Repeated failures that point to a missing decision or flawed spec are human blockers.
