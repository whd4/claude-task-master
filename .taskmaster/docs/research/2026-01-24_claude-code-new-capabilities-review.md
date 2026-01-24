# Claude Code New Capabilities Review (January 2026)

## Executive Summary

This document summarizes Claude Code's new capabilities discovered through the [anthropics/skills](https://github.com/anthropics/skills) repository, [agentskills/agentskills](https://github.com/agentskills/agentskills) specification, and official Claude Code documentation at [code.claude.com](https://code.claude.com).

---

## 1. Agent Skills System

### What Are Skills?

Skills are **folders of instructions, scripts, and resources** that Claude loads dynamically to improve performance on specialized tasks. They teach Claude how to complete specific tasks in a repeatable way.

### Skill Structure

```
my-skill/
├── SKILL.md           # Main instructions (required)
├── template.md        # Template for Claude to fill in
├── examples/
│   └── sample.md      # Example output showing expected format
└── scripts/
    └── validate.sh    # Script Claude can execute
```

### SKILL.md Format

```yaml
---
name: my-skill-name
description: A clear description of what this skill does and when to use it
disable-model-invocation: true  # Only user can invoke
allowed-tools: Read, Grep, Glob
context: fork                    # Run in subagent
agent: Explore                   # Which agent type
model: sonnet                    # Model override
---

# My Skill Name

Your skill instructions here...

## Examples
- Example usage 1
- Example usage 2
```

### Skill Locations (Priority Order)

| Location | Path | Applies to |
|----------|------|------------|
| Enterprise | Managed settings | All users in organization |
| Personal | `~/.claude/skills/<name>/SKILL.md` | All your projects |
| Project | `.claude/skills/<name>/SKILL.md` | This project only |
| Plugin | `<plugin>/skills/<name>/SKILL.md` | Where plugin is enabled |

### Key Frontmatter Fields

| Field | Description |
|-------|-------------|
| `name` | Unique identifier (lowercase, hyphens) |
| `description` | What skill does and when to use it |
| `disable-model-invocation` | Set `true` to prevent auto-loading |
| `user-invocable` | Set `false` to hide from `/` menu |
| `allowed-tools` | Tools Claude can use without asking |
| `context` | Set to `fork` to run in subagent |
| `agent` | Subagent type: `Explore`, `Plan`, `general-purpose` |
| `model` | Model override: `sonnet`, `opus`, `haiku` |
| `hooks` | Lifecycle hooks scoped to this skill |

### Dynamic Context Injection

Use `!`command`` syntax to run shell commands before skill content is sent:

```yaml
---
name: pr-summary
context: fork
agent: Explore
---

## Pull request context
- PR diff: !`gh pr diff`
- PR comments: !`gh pr view --comments`
```

---

## 2. Ultrathink (Extended Thinking)

### What Is Ultrathink?

**Ultrathink** enables extended thinking mode, giving Claude additional computation time to evaluate alternatives more thoroughly.

### Thinking Budget Levels

| Keyword | Budget Level |
|---------|--------------|
| `think` | Low |
| `think hard` | Medium |
| `think harder` | High |
| **`ultrathink`** | Maximum |

### How to Enable

Include the word **"ultrathink"** anywhere in your skill content:

```yaml
---
name: complex-analysis
description: Deep analysis requiring extensive reasoning
---

When analyzing this problem, ultrathink through all possibilities.

1. Consider all edge cases
2. Evaluate trade-offs thoroughly
3. Provide comprehensive recommendations
```

---

## 3. Sub-Agents

### What Are Sub-Agents?

Subagents are **specialized AI assistants** that handle specific types of tasks. Each runs in its own context window with:
- Custom system prompt
- Specific tool access
- Independent permissions
- Optional different model

### Built-In Subagents

| Agent | Model | Tools | Purpose |
|-------|-------|-------|---------|
| **Explore** | Haiku | Read-only | Fast codebase exploration |
| **Plan** | Inherits | Read-only | Research for planning mode |
| **general-purpose** | Inherits | All | Complex multi-step tasks |
| **Bash** | Inherits | Bash | Terminal commands |
| **Claude Code Guide** | Haiku | - | Questions about Claude Code |

### Creating Custom Subagents

Store in:
- `.claude/agents/` - Project-specific
- `~/.claude/agents/` - User-wide

```yaml
---
name: code-reviewer
description: Expert code review specialist. Use proactively after code changes.
tools: Read, Grep, Glob, Bash
model: sonnet
permissionMode: default
skills:
  - api-conventions
  - error-handling-patterns
---

You are a senior code reviewer ensuring high standards of code quality.

When invoked:
1. Run git diff to see recent changes
2. Focus on modified files
3. Begin review immediately

Review checklist:
- Code is clear and readable
- No exposed secrets or API keys
- Good test coverage
```

### Subagent CLI Definition

```bash
claude --agents '{
  "code-reviewer": {
    "description": "Expert code reviewer",
    "prompt": "You are a senior code reviewer...",
    "tools": ["Read", "Grep", "Glob", "Bash"],
    "model": "sonnet"
  }
}'
```

### Permission Modes

| Mode | Behavior |
|------|----------|
| `default` | Standard permission prompts |
| `acceptEdits` | Auto-accept file edits |
| `dontAsk` | Auto-deny prompts |
| `bypassPermissions` | Skip all checks |
| `plan` | Read-only exploration |

### Foreground vs Background Subagents

- **Foreground**: Blocking, interactive prompts work
- **Background**: Concurrent, inherits permissions, auto-denies new requests

Press **Ctrl+B** to background a running task.

---

## 4. Plugins

### What Are Plugins?

Plugins are **custom collections** that install with a single command:
- Slash commands
- Agents (subagents)
- MCP servers
- Hooks
- Skills

### Plugin Structure

```
my-plugin/
├── .claude-plugin/
│   └── plugin.json      # Plugin metadata
├── skills/              # Skills directory
├── agents/              # Subagent definitions
├── commands/            # Slash commands
└── hooks/               # Hook scripts
```

### Plugin Installation

```bash
# From marketplace
/plugin install taskmaster@anthropic-agent-skills

# From GitHub
/plugin marketplace add anthropics/skills
/plugin install document-skills@anthropic-agent-skills
```

### Marketplace Configuration

```json
{
  "name": "taskmaster",
  "owner": {
    "name": "Hamster",
    "email": "ralph@tryhamster.com"
  },
  "plugins": [
    {
      "name": "taskmaster",
      "source": "./packages/claude-code-plugin",
      "description": "AI-powered task management",
      "category": "productivity"
    }
  ]
}
```

---

## 5. Plan Mode

### What Is Plan Mode?

Plan mode is a **safe code analysis mode** where Claude researches your codebase before presenting implementation plans without making changes.

### Activating Plan Mode

```bash
# CLI flag
claude --plan

# Or set permissionMode in subagent
permissionMode: plan
```

---

## 6. Hooks

### Hook Events

| Event | Matcher | When Fires |
|-------|---------|------------|
| `PreToolUse` | Tool name | Before tool execution |
| `PostToolUse` | Tool name | After tool execution |
| `SubagentStart` | Agent name | When subagent begins |
| `SubagentStop` | Agent name | When subagent completes |
| `Stop` | (none) | When session/subagent ends |

### Hook Configuration

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Bash",
        "hooks": [
          { "type": "command", "command": "./scripts/validate.sh" }
        ]
      }
    ]
  }
}
```

### Exit Codes

| Code | Behavior |
|------|----------|
| 0 | Continue normally |
| 2 | Block the operation |
| Other | Log warning, continue |

---

## 7. Memory and CLAUDE.md

### Memory Management

Claude Code uses `CLAUDE.md` files for persistent context:

- `~/.claude/CLAUDE.md` - User-wide instructions
- `.claude/CLAUDE.md` or `CLAUDE.md` - Project instructions
- Nested directories - Auto-discovered when working in subdirectories

### Managing Memory

```bash
/memory          # View/edit CLAUDE.md
/context         # Check loaded context
```

---

## 8. Official Document Skills

The anthropics/skills repo includes production-quality document skills:

| Skill | Purpose |
|-------|---------|
| `docx` | Word document creation/editing |
| `pdf` | PDF manipulation |
| `pptx` | PowerPoint presentations |
| `xlsx` | Excel spreadsheets |

---

## 9. Integration with Task Master

### Current State

Task Master already has a Claude Code plugin structure:

```
.claude-plugin/marketplace.json     # Marketplace definition
packages/claude-code-plugin/        # Plugin source
```

### Enhancement Opportunities

1. **Convert CLI commands to Skills**
   - Each task-master command as a skill
   - Skills auto-loaded when working on tasks

2. **Create Task Master Subagents**
   - `taskmaster-planner` - Break down PRDs
   - `taskmaster-executor` - Execute tasks
   - `taskmaster-reviewer` - Review completions

3. **Implement Ultrathink for Complexity Analysis**
   - Use `ultrathink` in complexity analysis prompts
   - Better task breakdown with extended thinking

4. **Hook Integration**
   - `PreToolUse` to validate task dependencies
   - `PostToolUse` to auto-update task status
   - `SubagentStop` to commit progress

---

## 10. Key Resources

### Documentation
- [Skills Documentation](https://code.claude.com/docs/en/skills)
- [Sub-Agents Documentation](https://code.claude.com/docs/en/sub-agents)
- [Plugins Documentation](https://code.claude.com/docs/en/plugins)
- [Hooks Documentation](https://code.claude.com/docs/en/hooks)
- [Agent Skills Specification](https://agentskills.io)

### Repositories
- [anthropics/skills](https://github.com/anthropics/skills) - Official skills repo (51k+ stars)
- [agentskills/agentskills](https://github.com/agentskills/agentskills) - Open specification
- [hesreallyhim/awesome-claude-code](https://github.com/hesreallyhim/awesome-claude-code) - Curated resources

### Blog Posts
- [Introducing Agent Skills](https://www.anthropic.com/news/skills)
- [Claude Code Best Practices](https://www.anthropic.com/engineering/claude-code-best-practices)

---

## Summary of New Capabilities

| Feature | Description | Status |
|---------|-------------|--------|
| **Skills** | Reusable instruction folders | Production |
| **Sub-Agents** | Isolated context executors | Production |
| **Plugins** | Distribution mechanism | Production |
| **Ultrathink** | Extended thinking mode | Production |
| **Plan Mode** | Safe analysis mode | Production |
| **Hooks** | Lifecycle automation | Production |
| **Background Tasks** | Concurrent execution | Production |
| **Checkpointing** | State preservation | Production |

All these features are available now in Claude Code and can be leveraged by Task Master to create more powerful autonomous workflows.
