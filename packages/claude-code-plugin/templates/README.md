# Dynamic Context Templates

These templates demonstrate how to use dynamic context injection with the `!`command`` syntax in Task Master skills.

## What is Dynamic Context Injection?

Dynamic context injection allows skills to run shell commands and include their output as context before the skill content is sent to Claude. This enables skills to have up-to-date information about:

- Current task state
- Git status and history
- Test results
- Build errors
- Project structure

## Syntax

Use backticks with an exclamation mark prefix:

```markdown
!`command here`
```

The command output will replace this syntax before the skill is loaded.

## Available Templates

| Template | Purpose |
|----------|---------|
| `task-context.md` | Load current task state |
| `pr-context.md` | Load PR information for reviews |
| `project-overview.md` | Load project structure and config |
| `debug-context.md` | Load error context for debugging |
| `implementation-context.md` | Load context for implementing tasks |

## Usage in Skills

Include template content in your SKILL.md files:

```yaml
---
name: my-skill
description: Skill with dynamic context
---

## Current State
!`task-master list --status=in-progress`

## Git Context
!`git status --short`

[Your instructions here]
```

## Best Practices

1. **Limit output** - Use `head`, `tail`, or `grep` to control output size
2. **Handle errors** - Use `|| echo "fallback"` for graceful failures
3. **Be specific** - Only load context you'll actually use
4. **Cache awareness** - Commands run fresh each time skill loads

## Examples

### Task-Aware Skill
```yaml
---
name: smart-implementation
description: Implement with task awareness
---

## Active Task
!`task-master show $(task-master next --id-only 2>/dev/null)`

Implement the task above following project conventions.
```

### Review Skill
```yaml
---
name: code-review
description: Review recent changes
context: fork
agent: general-purpose
---

## Changes to Review
!`git diff HEAD~1`

Review these changes for quality and correctness.
```

### Debug Skill
```yaml
---
name: investigate-failure
description: Debug test failures
---

## Test Output
!`npm test 2>&1 | tail -50`

Analyze the failing tests and suggest fixes.
```

## Integration with Task Master

These templates work seamlessly with Task Master commands:

```bash
# In a skill, get current task
!`task-master show <id>`

# Get next available task
!`task-master next`

# Check project complexity
!`task-master complexity-report`
```

The dynamic context keeps your skills informed about project state without manual updates.
