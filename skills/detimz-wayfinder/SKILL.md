---
name: detimz-wayfinder
description: Clarify large or ambiguous work with a human-guided Markdown decision map. Use before specifying work with unresolved scope or decisions.
---

# Wayfinder

The `guide` agent is the workflow entry point for this skill. Wayfinder finds a safe route to a destination before implementation begins. It is deliberately human-in-the-loop: the agent researches, proposes, and challenges; the human settles product, scope, and trade-off decisions.

The default tracker is `wayfinder/MAP.md`. Keep the default local and Markdown-only. An external tracker may be added later as an adapter, but this skill must not require GitHub, GitLab, credentials, or issue IDs.

## When to use it

Use Wayfinder only when the request is large, ambiguous, or unscoped. Skip it for a small clear task. If no destination can be stated, ask the human before creating a map.

## The map

Create or update one `wayfinder/MAP.md`. Avoid generating ticket files or other tracker state unless the project explicitly asks for them. The map should remain a compact index that a fresh agent can read quickly. See [the local map reference](references/local-map.md) for the format:

```markdown
# Wayfinder Map: <name>

## Destination
<what finished work or handoff looks like>

## Notes
<standing constraints, preferences, relevant skills>

## Decisions so far
- <decision>: <short rationale>

## Open decisions
- [ ] <precise question> — <what it blocks>

## Not yet specified
<in-scope areas that are visible but not precise enough to become questions>

## Out of scope
<work deliberately excluded>
```

The map may be committed or kept local according to the user's project preference. Do not enforce Git tracking or add ignore rules automatically. If the user wants a private map, explain the collaboration and resume trade-off before changing repository configuration.

## Working loop

1. Read the existing map before asking questions.
2. State or confirm the destination and scope.
3. Inspect the repository and available tools for facts; do not ask the human for facts the agent can discover.
4. Present the current frontier of decisions, with a recommendation for each. Ask the human to settle them.
5. Update the map only with decisions the human has actually confirmed. Keep unresolved possibilities in `Open decisions` or `Not yet specified`.
6. Recompute the frontier after each response. Do not pretend the design is settled while decisions remain silently assumed.
7. When the route is clear, stop planning and hand off to `detimz-spec-gen`.

Wayfinder is not implementation. Do not edit production code, resolve multiple major decision branches by assumption, or silently turn a proposed answer into a settled decision.

## Parallelism

Research and independent fact-finding may run in parallel. Human decisions remain the synchronization point. Do not ask the human questions whose answers depend on another unresolved question; ask the current frontier first.

## Naming

Use precise terms: destination, decision, open decision, fog (`Not yet specified`), and out of scope. Do not use issue IDs or pretend Markdown entries are external tickets.
