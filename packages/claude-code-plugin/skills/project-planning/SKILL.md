---
description: Plan the order of Task Master work: dependencies, critical path, parallel streams, and risks. Use when the user asks for a roadmap or what can be done in parallel.
allowed-tools: Bash(task-master *)
---

# Project planning

1. `task-master list --with-subtasks --format=json` for the full graph.
2. ultrathink about the longest dependency chain, what can run in parallel without touching the same files, and which unknowns should be tested first.
3. Present milestones, critical path, parallel streams, risks, and open questions, citing task IDs.
4. Once the user agrees, apply it:

```bash
task-master add-dependency --id=<id> --depends-on=<id>
task-master remove-dependency --id=<id> --depends-on=<id>
task-master move --from=<id> --to=<id>
task-master validate-dependencies
```

`fix-dependencies` removes invalid links automatically. Run `validate-dependencies` first and show the user what it would affect.
