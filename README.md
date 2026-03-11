# mem0 Memory Skill for Claude Code

Persistent, intelligent memory for Claude Code powered by [mem0](https://mem0.ai). One command to install, one command to set up. Manage your entire memory lifecycle without leaving Claude.

## Quick Start

```bash
# Install (10 seconds)
curl -fsSL https://raw.githubusercontent.com/Rudrajmehta/mem0-claude-skills/main/install.sh | bash

# Setup (30 seconds — in Claude Code)
/memory setup
```

That's it. Your Claude now has persistent memory across sessions.

## What You Get

A single `/memory` command with 13 subcommands that compose the existing [mem0 MCP server](https://docs.mem0.ai/platform/mem0-mcp) and [mem0 platform](https://app.mem0.ai):

| Command | What it does |
|---------|-------------|
| `/memory setup` | First-time setup: installs MCP server, configures API key |
| `/memory on` | Enable the mem0 MCP server |
| `/memory off` | Disable the mem0 MCP server (memories preserved) |
| `/memory status` | Connection status, memory count, entities |
| `/memory search <query>` | Semantic search across your memories |
| `/memory browse [flags]` | Browse with filters: `--category`, `--since`, `--keyword` |
| `/memory stats` | Statistics: counts, categories, activity |
| `/memory cleanup` | Find and remove stale or duplicate memories |
| `/memory export [format]` | Export to file (markdown or json) |
| `/memory import` | Import memories from Claude.ai into mem0 |
| `/memory config` | View/update project settings (categories, instructions) |
| `/memory dashboard` | Open mem0 web dashboard |
| `/memory help` | Show all commands |

## How It Works

```
┌─────────────────────────────────────────┐
│  /memory skill (behavioral layer)       │
│  Routes commands, teaches Claude when    │
│  to store/recall memories automatically  │
├─────────────────────────────────────────┤
│  mem0 MCP Server (existing)             │
│  9 tools: add, search, get, update,     │
│  delete, list_entities, etc.            │
├─────────────────────────────────────────┤
│  mem0 Platform (existing)               │
│  Dashboard, categories, graph memory,   │
│  webhooks, export, v2 filters           │
└─────────────────────────────────────────┘
```

This skill builds **zero infrastructure**. It is a pure behavioral layer that:
1. Auto-bootstraps the existing mem0 MCP server
2. Provides user-friendly slash commands that compose existing MCP tools
3. Teaches Claude when to proactively store and recall memories
4. Directs users to [app.mem0.ai](https://app.mem0.ai) for dashboards and analytics

## Importing Memories from Claude

Already have memories in Claude.ai? Import them into mem0:

1. Run `/memory import` in Claude Code
2. It gives you an export prompt to run in Claude.ai
3. Copy the output, paste it back
4. All memories are imported with categories and dates preserved

## Background Memory Protocol

Once set up, Claude automatically:
- **Recalls** relevant context at the start of each session
- **Stores** preferences, decisions, patterns, and bug fixes as you work
- **Stays quiet** about it — memory works in the background without interrupting

See `memory-protocol.md` for the full behavior specification.

## Project Structure

```
skills/memory/
├── SKILL.md                  # Main router (parses subcommand, loads command doc)
├── scripts/
│   ├── check-mcp.sh          # Preprocessor: checks MCP status
│   └── setup.sh              # First-time MCP installation
├── commands/
│   ├── help.md               # /memory help
│   ├── setup.md              # /memory setup
│   ├── on.md                 # /memory on
│   ├── off.md                # /memory off
│   ├── status.md             # /memory status
│   ├── import.md             # /memory import
│   ├── search.md             # /memory search
│   ├── browse.md             # /memory browse
│   ├── stats.md              # /memory stats
│   ├── cleanup.md            # /memory cleanup
│   ├── export.md             # /memory export
│   ├── config.md             # /memory config
│   └── dashboard.md          # /memory dashboard
├── memory-protocol.md        # Background behavior (auto-store/recall rules)
└── export-prompts/
    └── claude.md             # Claude memory export prompt
```

## Prerequisites

- [Claude Code](https://claude.com/claude-code) installed
- [mem0 account](https://app.mem0.ai) (free tier available)
- mem0 API key ([get one here](https://app.mem0.ai/dashboard/api-keys))

## Testing

### Automated smoke tests

```bash
bash tests/smoke-test.sh
```

### Manual QA

See `tests/qa-checklist.md` for the full testing checklist.

## Team Onboarding

Share these two commands with your team:

```bash
# 1. Install the skill
curl -fsSL https://raw.githubusercontent.com/Rudrajmehta/mem0-claude-skills/main/install.sh | bash

# 2. In Claude Code
/memory setup
```

Each team member needs their own mem0 API key. Get one at https://app.mem0.ai/dashboard/api-keys.

## Dependencies

All existing — nothing new to build or maintain:

| Dependency | What | Owned by |
|-----------|------|----------|
| `mem0-mcp-server` | MCP server (PyPI) | mem0 |
| `claude` CLI | MCP management | Anthropic |
| `app.mem0.ai` | Dashboard & analytics | mem0 |
| `api.mem0.ai` | Platform API | mem0 |

## License

Apache 2.0
