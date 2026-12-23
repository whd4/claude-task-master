---
description: Write an implementation plan for a Task Master task without changing any files.
argument-hint: "[task ID]"
context: fork
agent: Plan
disable-model-invocation: true
---

# Plan a task

Write an implementation plan for this Task Master task: $ARGUMENTS

If no ID was given, use the one from `task-master next`. Read the task with `task-master show <id>`, then read the code it touches. Do not modify files or task state.

Return:

- **Goal**: one or two sentences
- **Changes**: each file, what changes, and the existing pattern to follow (with `file:line`)
- **Order**: steps that each leave the code working
- **Tests**: what to add and the commands to run
- **Risks and open questions**
