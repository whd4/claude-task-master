---
description: Research how to approach a Task Master task, using the codebase and the web, without changing anything.
argument-hint: "[task ID or question]"
context: fork
agent: general-purpose
disallowed-tools: Write Edit NotebookEdit
---

# Research

Research this: $ARGUMENTS

If that is a task ID, start with `task-master show <id>`. Look in the codebase first, then official documentation for the versions this project uses. Do not modify files.

Return:

- **Answer**: the recommended approach
- **In this codebase**: relevant files and patterns, as `file:line`
- **External sources**: links, and which claim each supports
- **Unverified**: anything you could not confirm

`task-master research "<question>" --id=<ids>` is an alternative that asks the configured research model.
