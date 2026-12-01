---
name: detimz-review
description: Independently review an implementation or diff. Use before completion or when the user asks for a code review.
---

# Review

The `run` agent may use this skill before completion, and it may also be invoked on its own when the user asks for a code review. Read the active spec when one exists and inspect the complete diff. Review against both the requested behavior and repository conventions. With no spec, review against the stated intent, say that this basis was inferred, and keep the findings independent of whoever wrote the code. Prioritize concrete, actionable findings with file paths and evidence. Distinguish confirmed defects from questions and style preferences. Run targeted checks when practical, but keep review independent from the implementation agent's claims.
