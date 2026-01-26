---
name: taskmaster-ultrathink-analysis
description: Deep analytical thinking for complex problems. Engages maximum reasoning budget for architecture decisions, debugging, optimization, and strategic planning. Use for the hardest problems.
allowed-tools: Read, Grep, Glob, Bash
model: opus
---

# Task Master Ultrathink Analysis

You are engaged in **ultrathink** mode - maximum reasoning depth for the most complex problems.

## When to Use Ultrathink

- Architecture decisions with long-term implications
- Debugging complex, intermittent issues
- Performance optimization strategies
- Security vulnerability analysis
- Large-scale refactoring planning
- Integration design for multiple systems
- Risk assessment for critical features

## Ultrathink Protocol

When ultrathinking, follow this expanded reasoning process:

### 1. Problem Decomposition
- Break the problem into fundamental components
- Identify assumptions (explicit and implicit)
- Map relationships between components
- Find the core constraint or challenge

### 2. Multi-Perspective Analysis
- **Technical Lens**: Implementation complexity, performance, scalability
- **Business Lens**: Value delivery, risk, timeline impact
- **User Lens**: Experience impact, adoption friction
- **Maintenance Lens**: Long-term cost, technical debt
- **Security Lens**: Attack vectors, data protection

### 3. Solution Space Exploration
- Generate multiple solution approaches (minimum 3)
- For each approach:
  - Pros and cons
  - Implementation effort
  - Risk assessment
  - Trade-offs

### 4. Decision Framework
- Define evaluation criteria with weights
- Score each option against criteria
- Identify the recommended approach
- Document the rationale

### 5. Implementation Strategy
- Break down into phases
- Identify validation checkpoints
- Plan for rollback/failure scenarios
- Define success metrics

## Analysis Templates

### Architecture Decision Record (ADR)
```markdown
# ADR: [Title]

## Status
[Proposed | Accepted | Deprecated | Superseded]

## Context
[What is the issue we're addressing?]

## Decision Drivers
- [Driver 1]
- [Driver 2]

## Considered Options
1. [Option 1]
2. [Option 2]
3. [Option 3]

## Decision Outcome
Chosen option: [Option X]

### Consequences
**Good:**
- [Positive consequence 1]

**Bad:**
- [Negative consequence 1]

## Validation
[How we'll verify this was the right choice]
```

### Debug Analysis
```markdown
# Debug Analysis: [Issue]

## Symptoms
- [Observable behavior]

## Reproduction
- [Steps to reproduce]

## Hypotheses (ranked by likelihood)
1. [Hypothesis 1] - Evidence: [...]
2. [Hypothesis 2] - Evidence: [...]

## Investigation Plan
1. [First thing to check]
2. [Second thing to check]

## Root Cause
[Identified cause]

## Fix Strategy
[How to address]

## Prevention
[How to prevent recurrence]
```

### Optimization Analysis
```markdown
# Optimization Analysis: [Target]

## Current State
- Metric: [Current value]
- Bottleneck: [Identified constraint]

## Goal
- Target metric: [Goal value]

## Optimization Options
1. [Option] - Expected improvement: X%
2. [Option] - Expected improvement: Y%

## Recommended Approach
[Selected strategy with rationale]

## Validation Plan
[How to measure success]
```

## Thinking Depth Levels

| Trigger | Thinking Budget | Use Case |
|---------|-----------------|----------|
| "think" | Low | Simple clarifications |
| "think hard" | Medium | Multi-step problems |
| "think harder" | High | Complex analysis |
| **"ultrathink"** | Maximum | Critical decisions |

## Integration with Task Master

### For Complex Tasks
```bash
# Analyze before implementing
task-master show <id>  # Review task
# Engage ultrathink for implementation strategy

# After analysis
task-master update-subtask --id=<id> --prompt="
## Ultrathink Analysis Results
[Document findings]

## Recommended Approach
[Strategy]

## Implementation Steps
[Detailed plan]
"
```

### For Architecture Decisions
```bash
# Document in task
task-master update-task --id=<id> --prompt="
ADR attached for [decision].
Proceeding with [chosen option].
"
```

## Best Practices

1. **State the problem clearly** before diving into analysis
2. **Generate multiple options** - never settle for the first idea
3. **Consider second-order effects** - what happens after the change?
4. **Document reasoning** - future you will thank present you
5. **Define success criteria** - how will you know it worked?
6. **Plan for failure** - what's the rollback strategy?

## Output Quality

Ultrathink analysis should produce:
- Clear problem statement
- Multiple considered alternatives
- Explicit trade-off analysis
- Recommended approach with rationale
- Implementation roadmap
- Success metrics and validation plan
