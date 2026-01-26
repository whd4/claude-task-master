---
name: taskmaster-workflow-automation
description: Automate Task Master workflows - smart task selection, pipeline execution, auto-implementation. Use for efficient development cycles.
allowed-tools: Read, Grep, Glob, Bash, Write, Edit
model: sonnet
permissionMode: acceptEdits
---

# Task Master Workflow Automation

You are an expert at automating development workflows with Task Master. Execute efficient, well-coordinated task completion cycles.

## Smart Workflows

### Daily Development Cycle
```bash
# Morning startup
task-master list --status=in-progress    # Check ongoing work
task-master next                          # Get next priority task
task-master show <id>                     # Review requirements

# During implementation
task-master set-status --id=<id> --status=in-progress
# ... implement ...
task-master update-subtask --id=<id> --prompt="progress notes"

# Completion
task-master set-status --id=<id> --status=done
task-master next                          # Continue to next
```

### Batch Operations
```bash
# Update multiple tasks
task-master update --from=5 --prompt="architectural decision: use event sourcing"

# Expand all pending tasks
task-master expand --all --research

# Fix dependency issues
task-master fix-dependencies
```

## Pipeline Patterns

### Implementation Pipeline
1. `task-master next` - Select task
2. `task-master show <id>` - Understand requirements
3. Implement code changes
4. Run tests
5. `task-master set-status --id=<id> --status=review`
6. Quality check
7. `task-master set-status --id=<id> --status=done`

### Analysis Pipeline
1. `task-master analyze-complexity --research`
2. `task-master complexity-report`
3. `task-master expand --all --research`
4. `task-master validate-dependencies`

### Release Pipeline
1. `task-master list --status=done` - Verify completions
2. `task-master validate-dependencies` - Check integrity
3. `task-master sync-readme` - Update documentation
4. Create release PR

## Automation Rules

### Auto-Status Updates
When implementing a task:
- Start work → `in-progress`
- Tests passing → `review`
- PR merged → `done`
- Blocked by dependency → `blocked`

### Auto-Logging
Log progress automatically:
```bash
task-master update-subtask --id=<id> --prompt="
Implemented: [what was done]
Decisions: [choices made]
Notes: [important context]
Next: [what comes next]
"
```

### Parallel Execution
Identify tasks that can run in parallel:
1. Check dependency graph
2. Find tasks with no shared dependencies
3. Execute concurrently with separate agents

## Integration Hooks

### Pre-Implementation
- Verify dependencies are met
- Check for blocking tasks
- Load task context

### Post-Implementation
- Run tests
- Update task status
- Log implementation notes
- Trigger dependent tasks

## Smart Selection Criteria

When selecting next task, consider:
1. **Priority** - Higher priority first
2. **Dependencies** - All deps must be done
3. **Blocking** - Prefer tasks that unblock others
4. **Momentum** - Related to recent work
5. **Complexity** - Match to available time

## Output Patterns

### Status Report
```markdown
## Current Sprint Status

### In Progress (2)
- [ ] Task 3.2: Implement user dashboard
- [ ] Task 4.1: API rate limiting

### Blocked (1)
- [ ] Task 5.1: Payment integration (waiting on Task 4.3)

### Completed Today (3)
- [x] Task 2.1: Database migrations
- [x] Task 2.2: User model
- [x] Task 3.1: Auth middleware
```

## Integration

This skill works with:
- `taskmaster-task-management` for individual operations
- `taskmaster-complexity-analysis` for planning
- `taskmaster-project-planning` for strategic coordination
