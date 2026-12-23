# Claude Code capabilities review

First written January 2026. Rewritten 23 December 2026 against the current [Claude Code docs](https://code.claude.com/docs/en/overview) and Claude Code 2.1.357.

## What the January version got wrong

| January claim | Current behavior |
| --- | --- |
| `think` < `think hard` < `think harder` < `ultrathink` set thinking budgets | Only `ultrathink` is recognized. It asks for deeper reasoning on that one turn. The other phrases are ordinary text. Use effort levels for a lasting change. ([docs](https://code.claude.com/docs/en/model-config)) |
| `claude --plan` starts plan mode | The flag is `claude --permission-mode plan`. ([docs](https://code.claude.com/docs/en/permission-modes)) |
| Checkpointing preserves state between sessions | Checkpoints undo Claude's file edits with `/rewind`. They are not a memory system. ([docs](https://code.claude.com/docs/en/checkpointing)) |
| The `Stop` hook runs when a session ends | `Stop` runs each time Claude finishes responding. `SessionEnd` runs when the session ends. ([docs](https://code.claude.com/docs/en/hooks)) |
| Subagents cannot start other subagents | They can, up to three layers deep by default. ([docs](https://code.claude.com/docs/en/sub-agents)) |
| Plugin agents can set `permissionMode` | It is ignored for plugin agents, as are `hooks` and `mcpServers`. ([docs](https://code.claude.com/docs/en/sub-agents)) |
| `/plugin install taskmaster@anthropic-agent-skills` | Taskmaster is not in that marketplace. From this repository: `/plugin install taskmaster --marketplace <owner>/claude-task-master` (Claude Code 2.1.275 or later). |

## Capabilities that matter for Task Master

- **Skills**: `skills/<name>/SKILL.md`. Plugin skills are invoked as `/plugin:skill`. `allowed-tools` pre-approves tools; it does not restrict them. Use `disallowed-tools` for that. ([docs](https://code.claude.com/docs/en/skills))
- **Injected commands**: `` !`command` `` runs before Claude sees the skill. If any such command fails, the whole skill is aborted. ([docs](https://code.claude.com/docs/en/skills))
- **Subagents**: newer fields include `background`, `memory`, `maxTurns`, `effort`, and `isolation: worktree`. ([docs](https://code.claude.com/docs/en/sub-agents))
- **State across sessions**: CLAUDE.md files and auto memory load in new sessions. A `SessionStart` hook can add live project state, including after compaction. ([memory](https://code.claude.com/docs/en/memory), [hooks](https://code.claude.com/docs/en/hooks))
- **Phone access**: the Code tab in the Claude mobile app runs cloud sessions, or drives a session on your computer through Remote Control. ([docs](https://code.claude.com/docs/en/mobile))

## What the plugin provides

- **10 skills** for managing, planning, implementing, and reviewing tasks.
- **7 agents**: the original orchestrator, executor, and checker, plus planner, researcher, debugger, and background worker.
- **1 hook**: at session start, resume, clear, and compaction, it gives Claude the in-progress and next tasks. It needs the `task-master` CLI on `PATH` and otherwise does nothing.

For "keep going until it is solved", Task Master has a built-in command: `task-master loop --iterations <n>`. It starts a fresh Claude Code session per iteration and logs progress to `.taskmaster/progress.txt`. Without `--sandbox` it uses `--dangerously-skip-permissions`, so nothing asks for approval; run it in a sandbox or a disposable checkout.

## Not verified

- `agentskills.io` could not be reached from the environment used for this update.
- "deepconf" and the `.tsk` format were not found in the sources read in January, and were not searched for again.

## Known gap

The plugin keeps its MCP configuration in `mcp.json`. Claude Code loads `.mcp.json` from the plugin root, or a path set by `mcpServers` in `plugin.json`. Neither exists here, so installing the plugin does not connect the Task Master MCP server. This predates the branch and is unchanged.
