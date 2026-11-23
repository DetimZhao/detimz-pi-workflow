# Recovery evidence checklist

Inspect, in order:

1. repository instructions;
2. `git status --short` and current branch;
3. recent diff and changed files;
4. `wayfinder/MAP.md`;
5. active files under `specs/`;
6. test output, logs, and generated artifacts;
7. acceptance criteria versus current repository state.

Use these statuses:

- `verified`: directly supported by a fresh command or inspected artifact;
- `in progress`: partial evidence exists;
- `unknown`: the interrupted action may or may not have happened;
- `blocked`: a human decision, access, or prerequisite is required.

Never reset or discard unexplained work without asking.
