---
description: Score how complex Task Master tasks are and break the hard ones into subtasks. Use when tasks look too large, or before starting a new batch of work.
allowed-tools: Bash(task-master *)
---

# Complexity analysis

1. `task-master analyze-complexity --research` scores every task. Limit it with `--id=1,3` or `--from=<id> --to=<id>`.
2. `task-master complexity-report` shows the result. This command only prints for people; for raw data read `.taskmaster/reports/task-complexity-report.json` (tagged lists add the tag name to the filename).
3. Expand what scored high: `task-master expand --id=<id> --research`, or `--all` for every eligible task.
4. `task-master validate-dependencies` checks the result.

`--research` needs a research model; leave it out if none is configured. `--force` replaces existing subtasks, along with their notes, so ask before using it.

ultrathink about whether each subtask can be finished and verified on its own. Merge or re-scope the ones that cannot.
