---
description: Look up, add, update, and change the status of Task Master tasks. Use when the user asks about project tasks, what to work on next, or wants progress recorded.
allowed-tools: Bash(task-master *)
---

# Task management

Use the `task-master` CLI, or the matching MCP tools if they are connected. Never edit `tasks.json` by hand.

| Goal | Command |
| --- | --- |
| Tasks that are ready to start | `task-master list --ready` |
| Filter by status | `task-master list --status=pending --with-subtasks` |
| Next task | `task-master next` |
| Full details | `task-master show <id>` |
| Change status | `task-master set-status --id=<id> --status=<status>` |
| Add a task | `task-master add-task --prompt="..."` |
| Revise one task | `task-master update-task --id=<id> --prompt="..."` |
| Revise a task and all later ones | `task-master update --from=<id> --prompt="..."` |
| Log notes on a subtask | `task-master update-subtask --id=<parent.sub> --prompt="..."` |

- IDs look like `3` (task) or `3.1` (subtask).
- Statuses: `pending`, `in-progress`, `review`, `done`, `deferred`, `cancelled`, `blocked`.
- Machine-readable output: `--format=json` on `list`, `next`, `show`, and `set-status`.
- `add-task --prompt`, `update*`, and `--research` call an AI model, so they need a configured provider and can take a minute.
- Confirm with the user before `remove-task`; it cannot be undone.

Log what worked, what did not, and any decisions on the subtask. Those notes are what the next session has to go on.
