# /memory help

Display the following command reference to the user:

```
/memory — Persistent memory powered by mem0

SETUP & CONNECTION
  /memory setup                First-time setup (install MCP server, configure API key)
  /memory on                   Enable the mem0 MCP server
  /memory off                  Disable the mem0 MCP server
  /memory status               Show connection status, memory count, entities

MEMORY OPERATIONS
  /memory search <query>       Semantic search across your memories
  /memory browse [options]     Browse memories with filters
                                 --category <name>   Filter by category
                                 --since <date>      Memories after date (YYYY-MM-DD)
                                 --keyword <text>    Keyword filter
  /memory stats                Memory statistics and category breakdown
  /memory cleanup              Find and remove stale or duplicate memories
  /memory export [format]      Export memories to file (json or markdown, default: markdown)

IMPORT & MIGRATE
  /memory import               Import memories from Claude's built-in memory into mem0

CONFIGURATION
  /memory config               View current project settings
  /memory config categories    Show custom categories
  /memory config instructions  Show custom extraction instructions
  /memory entity               List all entities (users, agents, apps)
  /memory entity default <id>  Change the default user/entity ID
  /memory dashboard            Open mem0 web dashboard (app.mem0.ai)

EXAMPLES
  /memory search "prefers TypeScript"
  /memory browse --category decisions --since 2025-01-01
  /memory stats
  /memory import
  /memory entity default alice
```
