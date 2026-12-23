---
description: Work through Task Master tasks one after another, either in this session or unattended with task-master loop. Use when the user wants to keep going until the tasks are done.
allowed-tools: Bash(task-master list *) Bash(task-master next *) Bash(task-master show *) Bash(task-master set-status *) Bash(task-master update-subtask *)
---

# Workflow automation

## In this session

Repeat until `task-master next` finds nothing, or a stop condition is met:

1. `task-master next`, then `task-master show <id>`.
2. `task-master set-status --id=<id> --status=in-progress`.
3. Implement it, then run the checks in the task's test strategy.
4. If they pass, set `done` (or `review` if someone should look first).
5. If they fail, log what you tried and try a different approach.

Stop and report to the user when the same task has failed three times, when requirements are ambiguous, or when the next step is destructive or outside the task. Mark a stuck task `blocked`. Never mark a task `done` with failing checks.

## Unattended

`task-master loop` starts a fresh Claude Code session for each iteration, one task at a time, and records progress in `.taskmaster/progress.txt`:

```bash
task-master loop --iterations 5
task-master loop --iterations 5 --tag my-feature --verbose
task-master loop --iterations 3 --prompt test-coverage
```

Presets: `default`, `test-coverage`, `linting`, `duplication`, `entropy`, or a path to a prompt file. `--sandbox` runs Claude in a Docker sandbox.

Without `--sandbox`, the loop runs Claude with `--dangerously-skip-permissions`: every command and edit goes through without asking. Tell the user this, suggest `--sandbox` or a disposable checkout plus an iteration limit, and let them start it. Do not start it yourself.
