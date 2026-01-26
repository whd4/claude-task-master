# Task Context Template

Use this template with dynamic context injection to load task information before working.

## Current Task Context

### Active Tasks
!`task-master list --status=in-progress 2>/dev/null || echo "No tasks in progress"`

### Next Available Task
!`task-master next 2>/dev/null || echo "No tasks available"`

### Recent Completions
!`task-master list --status=done 2>/dev/null | head -5 || echo "No completed tasks"`

## Project State

### Git Status
!`git status --short 2>/dev/null || echo "Not a git repository"`

### Recent Changes
!`git log --oneline -5 2>/dev/null || echo "No git history"`

## Usage

Include this template in a skill to automatically load task context:

```yaml
---
name: my-task-skill
description: Skill with task context
---

## Task Context
!`task-master list --status=in-progress`

[Your skill instructions here]
```
