# /memory on

Enable the mem0 MCP server.

## Steps

1. Check if already configured:
   ```bash
   claude mcp list 2>/dev/null | grep -qi "mem0"
   ```

2. If already configured, tell user: "mem0 MCP server is already enabled."

3. If not configured, ask the user for their API key and user ID (same as `/memory setup`). Then register:
   ```
   claude mcp add --scope user --transport stdio mem0 \
     --env MEM0_API_KEY="<their_key>" \
     --env MEM0_DEFAULT_USER_ID="<their_user_id>" \
     -- uvx mem0-mcp-server
   ```

4. Tell user:
   - "mem0 MCP server enabled."
   - "Restart Claude Code or start a new session for changes to take effect."
