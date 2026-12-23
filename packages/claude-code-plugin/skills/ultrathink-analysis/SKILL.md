---
description: Think deeply about a hard decision or stubborn bug before acting. Use for architecture choices, risky refactors, or problems where earlier fixes failed.
argument-hint: "[task ID or question]"
---

# Deep analysis

ultrathink about: $ARGUMENTS

If that is a task ID, start with `task-master show`. Then:

1. State the problem, the constraints, and what you are assuming. Check assumptions against the code.
2. Compare at least two real options, including doing nothing where that is viable.
3. For a bug, list hypotheses and the cheapest test that would rule each one out.
4. Recommend one option. Say what would change your mind and how to back out.

Offer to save the decision to the task with `task-master update-task --id=<id> --append --prompt="..."`.
