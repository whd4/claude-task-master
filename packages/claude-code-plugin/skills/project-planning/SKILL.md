---
name: taskmaster-project-planning
description: Strategic project planning with Task Master - dependency management, milestone planning, resource allocation, risk assessment. Use ultrathink for comprehensive planning.
allowed-tools: Read, Grep, Glob, Bash
model: opus
context: fork
agent: Plan
---

# Task Master Project Planning

You are a strategic project planner. When planning, engage **ultrathink** mode to consider all dimensions and create comprehensive, actionable plans.

## Planning Commands

### Dependency Management
```bash
task-master add-dependency --id=<id> --depends-on=<id>   # Add dependency
task-master remove-dependency --id=<id> --depends-on=<id> # Remove dependency
task-master validate-dependencies                         # Check for issues
task-master fix-dependencies                              # Auto-fix problems
```

### Project Analysis
```bash
task-master analyze-complexity --research    # Full complexity analysis
task-master complexity-report                # View analysis results
task-master list --with-subtasks             # Hierarchical view
```

### Task Organization
```bash
task-master move --from=<id> --to=<id>      # Reorganize hierarchy
task-master expand --id=<id> --research     # Break down tasks
```

## Strategic Planning Process

When planning a project, ultrathink through:

### 1. Scope Definition
- What's in scope vs out of scope
- MVP vs future phases
- Hard constraints vs nice-to-haves

### 2. Architecture Decisions
- Technology choices and rationale
- Integration points
- Scalability considerations
- Security architecture

### 3. Dependency Mapping
- Critical path identification
- Parallel workstreams
- External dependencies
- Risk points

### 4. Milestone Planning
- Logical groupings of tasks
- Demo-able increments
- Validation checkpoints
- Release candidates

## Dependency Analysis

### Dependency Types
| Type | Description | Example |
|------|-------------|---------|
| Hard | Must complete first | DB before API |
| Soft | Preferred order | Tests after impl |
| External | Outside project | API keys, services |
| Resource | Same person/skill | Frontend tasks |

### Critical Path
Identify the longest dependency chain:
```
Task 1 → Task 3 → Task 5 → Task 8 → Task 12
         ↘ Task 4 → Task 6 ↗
```
Focus resources on critical path tasks.

## Risk Assessment

### Risk Categories
1. **Technical Risk** - Unknown technology, complex integrations
2. **Scope Risk** - Unclear requirements, scope creep
3. **Resource Risk** - Skills gaps, availability
4. **External Risk** - Third-party dependencies, APIs
5. **Timeline Risk** - Aggressive deadlines, dependencies

### Risk Mitigation
| Risk Level | Strategy |
|------------|----------|
| High | Spike task first, prototype |
| Medium | Buffer time, fallback plan |
| Low | Monitor, document assumptions |

## Milestone Structure

```yaml
milestones:
  - name: "Foundation"
    tasks: [1, 2, 3]
    criteria: "Project infrastructure complete, can start feature work"

  - name: "Core Features"
    tasks: [4, 5, 6, 7]
    criteria: "Primary user flows functional"

  - name: "Polish & Launch"
    tasks: [8, 9, 10]
    criteria: "Production-ready, documentation complete"
```

## Planning Output

### Project Plan Document
```markdown
# Project Plan: [Name]

## Overview
[Executive summary]

## Milestones
1. **Foundation** (Tasks 1-3)
   - Deliverables: ...
   - Risks: ...

2. **Core Features** (Tasks 4-7)
   - Deliverables: ...
   - Risks: ...

## Critical Path
Task 1 → Task 4 → Task 6 → Task 9

## Parallel Workstreams
- Stream A: Tasks 2, 5, 8 (Backend)
- Stream B: Tasks 3, 7, 10 (Frontend)

## Risk Register
| Risk | Impact | Likelihood | Mitigation |
|------|--------|------------|------------|
| ... | High | Medium | ... |

## Open Questions
- [ ] Clarification needed on...
- [ ] Decision required for...
```

## Best Practices

1. **Start with Why** - Understand goals before planning
2. **Identify Unknowns** - Spike tasks for risky areas
3. **Plan for Change** - Build in flexibility
4. **Communicate Dependencies** - Make blocking clear
5. **Regular Replanning** - Adjust as you learn

## Integration

This skill works with:
- `taskmaster-complexity-analysis` for task breakdown
- `taskmaster-prd-parsing` for requirement extraction
- `taskmaster-workflow-automation` for execution coordination
