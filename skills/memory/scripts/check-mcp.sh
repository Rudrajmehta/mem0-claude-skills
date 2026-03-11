#!/bin/bash
# Check if mem0 MCP server is registered with Claude Code.
# Output is injected into SKILL.md via preprocessing.

if command -v claude &>/dev/null; then
  if claude mcp list 2>/dev/null | grep -qi "mem0"; then
    echo "MCP_STATUS: configured"
  else
    echo "MCP_STATUS: not_configured"
  fi
else
  echo "MCP_STATUS: claude_cli_not_found"
fi
