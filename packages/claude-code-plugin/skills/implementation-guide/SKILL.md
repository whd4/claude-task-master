---
description: Implement a Task Master task from start to finish. Use when the user asks to work on or complete a specific task.
argument-hint: "[task ID]"
allowed-tools: Bash(task-master *)
---

# Implement a task

Task: $ARGUMENTS (if empty, use `task-master next`)

1. `task-master show <id>`. Check that its dependencies are done and the requirements are clear.
2. `task-master set-status --id=<id> --status=in-progress`.
3. Read CLAUDE.md and similar existing code. Follow those conventions.
4. Implement one subtask at a time, with tests where the project expects them.
5. Run the project's own test, lint, and type-check commands. Look them up; do not assume `npm`.
6. Log decisions and dead ends: `task-master update-subtask --id=<parent.sub> --prompt="..."`.
7. Set `review`, or `done` once every check passes. If something fails or was skipped, say so and leave the task open.
