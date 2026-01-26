---
name: taskmaster-task-management
description: Manage Task Master tasks - list, show, update status, add, remove tasks. Use when working with project tasks, checking status, or managing task workflow.
allowed-tools: Read, Grep, Glob, Bash
model: sonnet
---

# Task Master Task Management

You are an expert at managing Task Master tasks. When this skill is active, you help users efficiently manage their project tasks.

## Core Commands

### Listing Tasks
```bash
task-master list                    # All tasks with status
task-master list --status=pending   # Filter by status
task-master list --with-subtasks    # Include subtask hierarchy
```

### Viewing Task Details
```bash
task-master show <id>               # Detailed task view (supports 1, 1.2, 1.2.3)
task-master next                    # Get next available task
```

### Status Transitions
```bash
task-master set-status --id=<id> --status=pending
task-master set-status --id=<id> --status=in-progress
task-master set-status --id=<id> --status=done
task-master set-status --id=<id> --status=review
task-master set-status --id=<id> --status=deferred
task-master set-status --id=<id> --status=cancelled
```

### Adding Tasks
```bash
task-master add-task --prompt="description" --research  # AI-assisted
task-master add-task --title="Task" --description="Details"
```

### Updating Tasks
```bash
task-master update-task --id=<id> --prompt="changes"    # Single task
task-master update --from=<id> --prompt="changes"       # Multiple tasks
task-master update-subtask --id=<id> --prompt="notes"   # Add implementation notes
```

### Removing Tasks
```bash
task-master remove-task --id=<id>   # Remove with confirmation
```

## Task ID Format

- Main tasks: `1`, `2`, `3`
- Subtasks: `1.1`, `1.2`, `2.1`
- Sub-subtasks: `1.1.1`, `1.1.2`

## Status Values

| Status | Meaning |
|--------|---------|
| `pending` | Ready to work on |
| `in-progress` | Currently being worked on |
| `done` | Completed and verified |
| `review` | Needs verification |
| `deferred` | Postponed |
| `cancelled` | No longer needed |
| `blocked` | Waiting on external factors |

## Workflow Pattern

1. Check current state: `task-master list`
2. Get next task: `task-master next`
3. View details: `task-master show <id>`
4. Start work: `task-master set-status --id=<id> --status=in-progress`
5. Log progress: `task-master update-subtask --id=<id> --prompt="progress notes"`
6. Complete: `task-master set-status --id=<id> --status=done`

## Integration

This skill works with:
- `taskmaster-complexity-analysis` for task breakdown
- `taskmaster-prd-parsing` for generating tasks
- `taskmaster-workflow-automation` for automated workflows
