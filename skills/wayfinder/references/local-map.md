# Local map format

`wayfinder/MAP.md` is the default and only required tracker artifact. Keep it compact so a fresh agent can read it quickly.

```markdown
# Wayfinder Map: <name>

## Destination
<what finished work or handoff looks like>

## Notes
<constraints and relevant skills>

## Decisions so far
- <decision>: <short rationale>

## Open decisions
- [ ] <precise question> — <what it blocks>

## Not yet specified
<visible in-scope areas that are not precise enough to ticket>

## Out of scope
<work deliberately excluded>
```

Do not create ticket files by default. The map may be committed or kept local according to project preference; the skill must not silently modify `.gitignore`.
