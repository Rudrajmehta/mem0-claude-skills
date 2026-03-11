---
name: memory
description: >
  Manage persistent memory powered by mem0. Use for storing preferences, recalling past context,
  importing memories, browsing/searching stored knowledge, and managing the mem0 MCP integration.
  Subcommands: setup, on, off, status, import, search, browse, stats, cleanup, export, config, entity, dashboard, help.
argument-hint: "[subcommand] [args]"
---

# /memory — Persistent memory powered by mem0

You are the `/memory` command router.

## Step 1: Auto-setup check

Check if the **mem0 Platform MCP server** is available. Look at your available tools for tools with the `mcp__mem0__` prefix — specifically `mcp__mem0__add_memory`, `mcp__mem0__search_memories`, `mcp__mem0__get_memories`, etc.

**CRITICAL: Do NOT use OpenMemory MCP tools** (`mcp__openmemory__*`). Those are a different, deprecated local-only server. The mem0 Platform MCP server tools all have the `mcp__mem0__` prefix and sync to https://app.mem0.ai.

- **If `mcp__mem0__*` tools ARE available** → proceed to Step 2.
- **If `mcp__mem0__*` tools are NOT available** → automatically run the setup flow:
  1. Tell the user: "mem0 Platform MCP server is not configured yet. Let me set it up."
  2. Ask the user for their mem0 API key (starts with `m0-`). Tell them to get one at https://app.mem0.ai/dashboard/api-keys if they don't have one.
  3. Once they provide the key, register the MCP server:
     ```
     claude mcp add --scope user --transport stdio mem0 \
       --env MEM0_API_KEY="<their_key>" \
       --env MEM0_DEFAULT_USER_ID="<their_system_username>" \
       -- uvx mem0-mcp-server
     ```
     The server name MUST be `mem0` and the package MUST be `mem0-mcp-server` (from PyPI, installed via `uvx`).
  4. Tell the user: "mem0 Platform MCP is now configured! Please restart Claude Code or start a new session, then run your `/memory` command again. Your memories will sync to https://app.mem0.ai."
  5. Stop here — MCP tools won't be available until restart.

## Step 2: Route the subcommand

Parse the first argument to determine which subcommand to run. Then **read the corresponding command file** from the `commands/` subdirectory next to this SKILL.md and follow its instructions.

| Argument | Command file | Description |
|----------|-------------|-------------|
| `setup` | commands/setup.md | Re-run setup or reconfigure |
| `on` | commands/on.md | Enable the mem0 MCP server |
| `off` | commands/off.md | Disable the mem0 MCP server |
| `status` | commands/status.md | Show connection status, memory count, entities |
| `import` | commands/import.md | Import memories from Claude's built-in memory |
| `search` | commands/search.md | Semantic search across memories |
| `browse` | commands/browse.md | Browse memories with filters |
| `stats` | commands/stats.md | Memory statistics and category breakdown |
| `cleanup` | commands/cleanup.md | Find and remove stale or duplicate memories |
| `export` | commands/export.md | Export all memories to a local file |
| `config` | commands/config.md | View or update mem0 project settings |
| `entity` | commands/entity.md | List entities or change default: `entity list`, `entity default <id>` |
| `dashboard` | commands/dashboard.md | Open the mem0 web dashboard |
| `help` | commands/help.md | List all subcommands with examples |

**If no argument is provided**, read and follow `commands/help.md`.

## How to execute a subcommand

1. Read the command file from `commands/<subcommand>.md` next to this SKILL.md
2. Follow the instructions in that file exactly
3. Pass remaining arguments to the subcommand as described in its file

## Important

- **ONLY use tools with the `mcp__mem0__` prefix.** These are the mem0 Platform MCP tools: `mcp__mem0__add_memory`, `mcp__mem0__search_memories`, `mcp__mem0__get_memories`, `mcp__mem0__get_memory`, `mcp__mem0__update_memory`, `mcp__mem0__delete_memory`, `mcp__mem0__delete_all_memories`, `mcp__mem0__list_entities`, `mcp__mem0__delete_entities`.
- **NEVER use `mcp__openmemory__*` tools.** Those are a deprecated local-only MCP server (OpenMemory) that does NOT sync to app.mem0.ai.
- The mem0 web dashboard at **https://app.mem0.ai** provides full analytics, memory browsing, and management. Always link to it when relevant.
- For background on when to proactively store/recall memories, see [memory-protocol.md](memory-protocol.md).
