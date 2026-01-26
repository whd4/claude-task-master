# Project Overview Template

Use this template to load comprehensive project context.

## Project Structure

### Directory Layout
!`ls -la 2>/dev/null | head -20`

### Source Structure
!`find src -type f -name "*.ts" 2>/dev/null | head -20 || find . -type f -name "*.ts" 2>/dev/null | head -20 || echo "No TypeScript files found"`

## Task Master State

### Task Summary
!`task-master list 2>/dev/null | head -30 || echo "Task Master not initialized"`

### Complexity Report
!`task-master complexity-report 2>/dev/null | head -20 || echo "No complexity report available"`

## Configuration

### Package Info
!`cat package.json 2>/dev/null | head -30 || echo "No package.json"`

### Task Master Config
!`cat .taskmaster/config.json 2>/dev/null || echo "No Task Master config"`

## Usage

Include in planning and analysis skills:

```yaml
---
name: project-analysis
description: Analyze project state
context: fork
agent: Plan
---

## Project Context
!`task-master list`
!`ls -la src/`

[Analysis instructions here]
```
