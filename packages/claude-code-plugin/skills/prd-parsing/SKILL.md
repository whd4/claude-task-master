---
description: Turn a product requirements document (PRD) into Task Master tasks. Use when the user has a PRD or spec and wants tasks from it.
allowed-tools: Bash(task-master *)
---

# PRD parsing

1. Read the PRD. Raise gaps or contradictions with the user first; vague requirements become vague tasks.
2. Check for existing tasks with `task-master list`.
3. Parse it:
   - New project: `task-master parse-prd <file>`
   - Existing tasks: `task-master parse-prd <file> --append`, using a PRD that holds only the new requirements
   - Optional: `--num-tasks <n>`, `--research`, `--tag <tag>`
4. Compare the tasks with the PRD. Every requirement should map to a task, and every task should say how to verify it.
5. `task-master validate-dependencies`, then consider the complexity-analysis skill.

`--force` overwrites existing tasks. Do not use it without the user's agreement.

PRDs belong in `.taskmaster/docs/`; examples are in `.taskmaster/templates/`.
