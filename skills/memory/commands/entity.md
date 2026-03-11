# /memory entity

Manage mem0 entities (users, agents, apps, runs).

## Subcommands

### `/memory entity` (no args) or `/memory entity list`

List all entities that have memories stored.

Call **`mcp__mem0__list_entities`** and display results:

```
mem0 Entities
─────────────
Users:   user1, user2
Agents:  agent1
Apps:    (none)
Runs:    (none)

Current default: <MEM0_DEFAULT_USER_ID>
Change default: /memory entity default <id>
```

### `/memory entity default <id>`

Change the default user ID used for all memory operations.

1. Re-register the MCP server with the new user ID:
   ```
   claude mcp remove --scope user mem0
   ```
   Then:
   ```
   claude mcp add --scope user --transport stdio mem0 \
     --env MEM0_API_KEY="<existing_key>" \
     --env MEM0_DEFAULT_USER_ID="<new_id>" \
     -- uvx mem0-mcp-server
   ```

2. Tell the user:
   - "Default entity changed to `<new_id>`."
   - "Restart Claude Code for this to take effect."
   - "All future memory operations will use this entity by default."

**Note:** To find the current API key, check the existing MCP config:
```bash
claude mcp list 2>/dev/null
```

If the key isn't visible, ask the user to provide it again.
