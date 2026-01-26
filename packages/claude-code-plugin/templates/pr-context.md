# Pull Request Context Template

Use this template to load PR context for code review and completion.

## Pull Request Information

### PR Details
!`gh pr view 2>/dev/null || echo "No PR in current branch"`

### PR Diff
!`gh pr diff 2>/dev/null | head -100 || echo "No PR diff available"`

### PR Comments
!`gh pr view --comments 2>/dev/null || echo "No comments"`

### PR Checks
!`gh pr checks 2>/dev/null || echo "No checks available"`

## Related Tasks

### Task from Branch Name
!`git branch --show-current | grep -oE '[0-9]+' | head -1 | xargs -I {} task-master show {} 2>/dev/null || echo "No task ID in branch name"`

## Usage

Include in skills for PR-related workflows:

```yaml
---
name: pr-review-skill
description: Review current PR
context: fork
agent: general-purpose
---

## PR Context
!`gh pr view`
!`gh pr diff`

[Review instructions here]
```
