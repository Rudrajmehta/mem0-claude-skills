# /memory off

Disable the mem0 MCP server. Memories are preserved in mem0 — this only disconnects the MCP tools from Claude Code.

## Steps

1. Check if currently configured:
   ```bash
   claude mcp list 2>/dev/null | grep -qi "mem0"
   ```

2. If not configured → tell user "mem0 MCP server is not currently enabled. Nothing to do."

3. Remove the MCP server:
   ```bash
   claude mcp remove --scope user mem0
   ```

4. Tell user:
   - "mem0 MCP server disabled. Memory tools are no longer available in Claude Code."
   - "Your memories are preserved — re-enable anytime with `/memory on`."
   - "You can still access your memories at https://app.mem0.ai"
