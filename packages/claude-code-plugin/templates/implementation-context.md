# Implementation Context Template

Use this template to load context before implementing a task.

## Task Details

### Current Task
!`task-master show $(task-master list --status=in-progress 2>/dev/null | grep -oE '^[0-9.]+' | head -1) 2>/dev/null || echo "No task in progress"`

### Task Dependencies
!`task-master validate-dependencies 2>/dev/null | head -10 || echo "Dependencies OK"`

## Codebase Context

### Related Files (from task)
!`task-master show $(task-master list --status=in-progress 2>/dev/null | grep -oE '^[0-9.]+' | head -1) 2>/dev/null | grep -i "file\|path" || echo "No files specified"`

### Project Conventions
!`cat CLAUDE.md 2>/dev/null | head -50 || echo "No CLAUDE.md found"`

## Environment

### Node/NPM
!`node --version && npm --version`

### Installed Dependencies
!`cat package.json 2>/dev/null | grep -A 20 '"dependencies"' | head -25 || echo "No dependencies"`

## Usage

Include in implementation skills:

```yaml
---
name: implement-task
description: Implement current task
permissionMode: acceptEdits
---

## Implementation Context
!`task-master show $TASK_ID`
!`cat CLAUDE.md | head -30`

[Implementation instructions here]
```
