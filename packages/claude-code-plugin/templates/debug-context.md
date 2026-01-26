# Debug Context Template

Use this template to load debugging context for issue investigation.

## Error Context

### Recent Test Output
!`npm test 2>&1 | tail -50 || echo "No test output"`

### Build Errors
!`npm run build 2>&1 | grep -i "error\|Error\|ERROR" | head -20 || echo "No build errors"`

### Type Errors
!`npm run typecheck 2>&1 | grep -i "error" | head -20 || echo "No type errors"`

## Recent Changes

### Git Diff
!`git diff HEAD~3 --stat 2>/dev/null || echo "No recent changes"`

### Recent Commits
!`git log --oneline -10 2>/dev/null || echo "No git history"`

### Changed Files
!`git diff --name-only HEAD~3 2>/dev/null || echo "No changed files"`

## Task Context

### Current Task
!`task-master list --status=in-progress 2>/dev/null || echo "No task in progress"`

### Blocked Tasks
!`task-master list --status=blocked 2>/dev/null || echo "No blocked tasks"`

## Usage

Include in debugging skills:

```yaml
---
name: debug-analysis
description: Investigate issues
model: sonnet
---

## Debug Context
!`npm test 2>&1 | tail -30`
!`git diff HEAD~1`

[Debug instructions here]
```
