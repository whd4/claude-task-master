---
description: Review the current changes against the requirements of a Task Master task.
argument-hint: "[task ID]"
context: fork
agent: general-purpose
disable-model-invocation: true
---

# Review changes against a task

Review the uncommitted changes, or this branch's commits if there are none, against Task Master task: $ARGUMENTS

1. Read the task with `task-master show <id>`. If no ID was given, use the in-progress task.
2. Read the diff, and enough surrounding code to judge it.
3. Run the checks named in the task's test strategy.

Report only. Do not edit files or change task status.

- **Requirements**: met, partly met, or missing, with evidence for each
- **Problems**: `file:line`, what goes wrong and when, most serious first
- **Checks**: commands run and their real results
- **Verdict**: ready for `done`, or what must change first
