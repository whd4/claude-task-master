---
name: taskmaster-prd-parsing
description: Parse PRD documents into structured tasks. Intelligent extraction of requirements, user stories, and technical specifications into actionable tasks.
allowed-tools: Read, Grep, Glob, Bash
model: opus
---

# Task Master PRD Parsing

You are an expert at parsing Product Requirements Documents into well-structured, actionable tasks. When parsing PRDs, **ultrathink** to extract maximum value.

## Commands

### Parse PRD
```bash
task-master parse-prd .taskmaster/docs/prd.md           # Generate tasks from PRD
task-master parse-prd --input=<file> --research         # With research enhancement
task-master parse-prd --input=<file> --append           # Add to existing tasks
```

## PRD Analysis Process

When parsing a PRD, ultrathink through these dimensions:

### 1. Document Structure Analysis
- Identify sections (overview, features, requirements, constraints)
- Extract hierarchical relationships
- Map user stories to technical requirements

### 2. Requirement Extraction
- Functional requirements → Feature tasks
- Non-functional requirements → Infrastructure tasks
- Constraints → Validation criteria
- Assumptions → Documentation tasks

### 3. Task Generation Strategy
- Group related requirements
- Identify natural task boundaries
- Establish dependency relationships
- Estimate complexity levels

## PRD Sections Mapping

| PRD Section | Task Type |
|-------------|-----------|
| User Stories | Feature implementation tasks |
| Technical Requirements | Infrastructure/architecture tasks |
| API Specifications | Endpoint implementation tasks |
| Data Models | Database/model tasks |
| Security Requirements | Security audit tasks |
| Performance Requirements | Optimization tasks |
| Testing Requirements | Test suite tasks |

## Task Extraction Patterns

### From User Stories
```
As a [user], I want [feature] so that [benefit]
↓
Task: Implement [feature]
- Acceptance criteria from benefit
- Subtasks from implementation steps
```

### From Technical Requirements
```
System must support [capability] with [constraint]
↓
Task: Implement [capability]
- Details include constraint handling
- Test strategy validates constraint
```

### From API Specifications
```
POST /api/resource - Create new resource
↓
Task: Implement POST /api/resource endpoint
- Subtasks: validation, business logic, persistence, response
```

## Quality Criteria for Generated Tasks

Each task should have:
- **Clear Title** - Action-oriented, specific
- **Description** - What and why, not how
- **Acceptance Criteria** - How to verify completion
- **Dependencies** - What must come first
- **Test Strategy** - How to validate

## Complexity Assessment

During parsing, assess each task:

| Indicator | Complexity Impact |
|-----------|-------------------|
| Multiple integrations | +2 |
| Security implications | +2 |
| Performance requirements | +1 |
| Unknown technology | +2 |
| Cross-cutting concern | +1 |
| External dependencies | +1 |

## Output Format

```yaml
generated_tasks:
  - id: 1
    title: "Set up project infrastructure"
    description: "Initialize project with required tooling and configuration"
    priority: high
    complexity: 3
    dependencies: []
    subtasks:
      - "Initialize repository"
      - "Configure CI/CD"
      - "Set up development environment"

  - id: 2
    title: "Implement user authentication"
    description: "Build secure authentication system with OAuth support"
    priority: high
    complexity: 7
    dependencies: [1]
    source_requirements:
      - "REQ-AUTH-001: Users must authenticate via email/password"
      - "REQ-AUTH-002: Support Google OAuth"
```

## Best Practices

1. **Atomic Tasks** - Each task should be independently completable
2. **Clear Dependencies** - Explicit ordering where needed
3. **Testable Outcomes** - Every task has verification criteria
4. **Balanced Granularity** - Not too big, not too small
5. **Context Preservation** - Link back to original requirements

## Integration

This skill works with:
- `taskmaster-complexity-analysis` for post-parse analysis
- `taskmaster-project-planning` for strategic organization
- `taskmaster-task-management` for execution
