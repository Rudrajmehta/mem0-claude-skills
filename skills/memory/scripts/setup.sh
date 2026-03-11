#!/bin/bash
# First-time setup for mem0 MCP server with Claude Code.
# Called by Claude during /memory setup — Claude handles the interactive parts.

set -e

echo "=== mem0 Memory Setup ==="

# 1. Check if already registered
if command -v claude &>/dev/null && claude mcp list 2>/dev/null | grep -qi "mem0"; then
  echo "ALREADY_CONFIGURED: mem0 MCP server is already registered."
  echo "Run /memory status to check connection."
  exit 0
fi

# 2. Check for API key
if [ -z "$MEM0_API_KEY" ]; then
  echo "NEEDS_API_KEY: No MEM0_API_KEY found in environment."
  echo "Get your API key from https://app.mem0.ai/dashboard/api-keys"
  exit 1
fi

# 3. Check for user ID (default to system username)
MEM0_USER_ID="${MEM0_DEFAULT_USER_ID:-$(whoami)}"

# 4. Register mem0 MCP server
echo "Registering mem0 MCP server..."
claude mcp add --scope user --transport stdio mem0 \
  --env MEM0_API_KEY="$MEM0_API_KEY" \
  --env MEM0_DEFAULT_USER_ID="$MEM0_USER_ID" \
  -- uvx mem0-mcp-server

echo "SETUP_COMPLETE: mem0 MCP server registered."
echo "USER_ID: $MEM0_USER_ID"
echo "Restart Claude Code or start a new session for MCP tools to become available."
