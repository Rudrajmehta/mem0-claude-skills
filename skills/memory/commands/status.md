# /memory status

Show the current status of the mem0 memory integration.

## Steps

### 1. Check MCP connection

```bash
claude mcp list 2>/dev/null | grep -i "mem0"
```

Report whether mem0 MCP server is registered.

### 2. If MCP is connected, gather stats using MCP tools

Call these mem0 Platform MCP tools (prefix `mcp__mem0__`):

- **`mcp__mem0__list_entities`** → show all user/agent/app entities stored
- **`mcp__mem0__get_memories`** with `user_id` filter → get memory count

**Do NOT use `mcp__openmemory__*` tools** — those are a different server.

### 3. Format output

Display a clean status summary:

```
mem0 Memory Status
──────────────────
MCP Server:    connected
User ID:       <user_id>
Total Memories: <count>
Entities:      <list>

Dashboard: https://app.mem0.ai
```

If MCP is NOT connected, show:

```
mem0 Memory Status
──────────────────
MCP Server:    not connected

Run /memory setup to configure, or /memory on to re-enable.
```
