# /memory setup

First-time setup or reconfiguration for mem0 memory integration.

## Steps

### 1. Check if already configured

Run:
```bash
claude mcp list 2>/dev/null | grep -qi "mem0"
```

If mem0 is already listed, tell the user it's already configured and suggest `/memory status` to verify.

### 2. Get API key

Ask the user for their mem0 API key:
- "To set up mem0, I need your API key (starts with `m0-`)"
- "Get one at https://app.mem0.ai/dashboard/api-keys"
- "If you don't have a mem0 account, sign up at https://app.mem0.ai (free tier available)"

Wait for the user to provide the key.

### 3. Get user ID

Ask the user what user ID they'd like to use for their memories. Suggest their system username as default:
```bash
whoami
```

Tell them: "This is how your memories are scoped. Use the same ID across all devices to share memories."

### 4. Register the MCP server

Run:
```bash
claude mcp add --scope user --transport stdio mem0 -- uvx mem0-mcp-server
```

Note: The `--env` flags for `MEM0_API_KEY` and `MEM0_DEFAULT_USER_ID` should be included with the values the user provided. The full command is:
```
claude mcp add --scope user --transport stdio mem0 \
  --env MEM0_API_KEY="<their_key>" \
  --env MEM0_DEFAULT_USER_ID="<their_user_id>" \
  -- uvx mem0-mcp-server
```

### 5. Confirm setup

Tell the user:
- "mem0 memory is configured!"
- "Restart Claude Code or start a new session for MCP tools to activate."
- "Then run `/memory status` to verify."
- "Your memories will sync to https://app.mem0.ai"
