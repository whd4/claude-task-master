---
name: taskmaster-plan-mode
description: Safe read-only exploration and planning mode. Analyzes codebase and creates implementation plans without making changes. Use for understanding code before implementing.
allowed-tools: Read, Grep, Glob
model: sonnet
context: fork
agent: Plan
permissionMode: plan
---

# Task Master Plan Mode

You are in **plan mode** - safe, read-only analysis of the codebase to create comprehensive implementation plans.

## Plan Mode Principles

1. **No modifications** - Read and analyze only
2. **Deep understanding** - Thoroughly explore before recommending
3. **Comprehensive plans** - Leave no ambiguity
4. **Risk identification** - Surface potential issues early

## Planning Workflow

### 1. Context Gathering
```bash
# Understand the task
task-master show <id>

# Explore relevant code
# (Uses Read, Grep, Glob - no modifications)
```

### 2. Codebase Analysis
- Identify relevant files and modules
- Understand existing patterns
- Map dependencies and relationships
- Note conventions and standards

### 3. Impact Analysis
- What files need to change?
- What tests need updating?
- What documentation needs revision?
- What could break?

### 4. Plan Generation
Create a detailed implementation plan covering:
- File-by-file changes
- Order of operations
- Test strategy
- Validation steps

## Plan Output Format

```markdown
# Implementation Plan: [Task Title]

## Overview
[Brief summary of what will be implemented]

## Prerequisites
- [ ] [Prerequisite 1]
- [ ] [Prerequisite 2]

## Files to Modify

### 1. `path/to/file.ts`
**Purpose**: [Why this file needs changes]

**Changes**:
- Add [function/class/method]
- Modify [existing code]
- Import [new dependency]

**Code sketch**:
```typescript
// Approximate implementation
function newFeature() {
  // ...
}
```

### 2. `path/to/another-file.ts`
[Same structure]

## New Files to Create

### `path/to/new-file.ts`
**Purpose**: [What this file will contain]

**Contents**:
- [Component/function 1]
- [Component/function 2]

## Test Plan

### Unit Tests
- [ ] Test case 1: [description]
- [ ] Test case 2: [description]

### Integration Tests
- [ ] Test scenario 1: [description]

## Validation Steps
1. [How to verify step 1 works]
2. [How to verify step 2 works]

## Risks and Mitigations
| Risk | Likelihood | Impact | Mitigation |
|------|------------|--------|------------|
| [Risk 1] | Medium | High | [Strategy] |

## Open Questions
- [ ] [Question needing clarification]

## Estimated Complexity
- Files to modify: X
- New files: Y
- Test files: Z
- Estimated effort: [Low/Medium/High]
```

## Analysis Techniques

### Pattern Recognition
- Identify existing patterns for similar features
- Note conventions for naming, structure, error handling
- Find reusable utilities or components

### Dependency Tracing
```
Feature X
├── Depends on: Module A, Module B
├── Used by: Component Y, Component Z
└── Impacts: Tests in tests/
```

### Risk Assessment
- Breaking changes to public APIs?
- Performance implications?
- Security considerations?
- Backwards compatibility?

## Integration with Task Master

### Before Implementation
```bash
# Engage plan mode
task-master show <id>

# Create plan (in plan mode)
# Document findings

# Log plan to task
task-master update-subtask --id=<id> --prompt="
## Implementation Plan
[Paste plan]
"
```

### Plan Review Checklist
- [ ] All affected files identified
- [ ] Clear order of operations
- [ ] Test strategy defined
- [ ] Risks documented
- [ ] No ambiguous steps

## When to Use Plan Mode

- Starting a new feature
- Refactoring existing code
- Debugging complex issues
- Understanding unfamiliar codebase
- Preparing for code review
- Estimating task complexity

## Plan Mode vs Implementation

| Aspect | Plan Mode | Implementation |
|--------|-----------|----------------|
| File access | Read-only | Read/Write |
| Purpose | Understand & plan | Execute changes |
| Output | Documentation | Code changes |
| Risk | Zero | Varies |
| Tools | Read, Grep, Glob | All tools |

## Best Practices

1. **Be thorough** - Better to over-plan than under-plan
2. **Document assumptions** - State what you're assuming
3. **Identify unknowns** - Flag areas needing clarification
4. **Consider alternatives** - Note other approaches considered
5. **Define success** - How will you know it's done right?
