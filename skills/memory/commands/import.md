# /memory import

Import Claude's built-in memories into mem0.

## How it works

Claude has stored memories about the user that are loaded into conversation context. This command reads those memories directly and imports them into mem0 via the Platform MCP server, so they're accessible across all tools and visible at https://app.mem0.ai.

## Flow

### 1. Recall your stored memories

You (Claude) already have access to your stored memories about this user — they're part of your conversation context. Recall ALL of them now. Organize them into these categories:

1. **Instructions**: Rules the user asked you to follow — tone, format, style, "always do X", "never do Y", behavioral corrections.
2. **Identity**: Name, location, education, family, relationships, languages, personal interests.
3. **Career**: Current and past roles, companies, skill areas.
4. **Projects**: Projects they built or committed to, status, key decisions.
5. **Preferences**: Opinions, tastes, working-style preferences.

### 2. Show the user what you found

Display all recalled memories grouped by category. Ask the user:
- "I found N memories across your Claude profile. Here they are — should I import all of these into mem0?"
- Let them review, remove any they don't want, or add any that are missing.
- Wait for confirmation before importing.

### 3. Import into mem0

For each confirmed memory, call **`mcp__mem0__add_memory`** with:
- `text`: the memory content, written as a clear standalone statement
- `user_id`: the configured default user ID
- `metadata`: `{"source": "claude_import", "category": "<category>"}`

**Use `mcp__mem0__add_memory` only.** Do NOT use `mcp__openmemory__*` tools.

### 4. Report results

```
Import Complete
───────────────
Total imported:  N memories
  Instructions:  X
  Identity:      X
  Career:        X
  Projects:      X
  Preferences:   X

View in dashboard: https://app.mem0.ai
```

### 5. If no memories are found

If you don't have any stored memories about this user (e.g., running in Claude Code where built-in memories may not be available), tell the user:

"I don't have any stored memories about you in this session. This can happen in Claude Code, which doesn't load Claude.ai memories.

**Two options:**
1. **Run `/memory import` in Claude.ai chat or Cowork** where your memories are available — the import will work automatically there.
2. **Manual import:** Tell me about yourself — your preferences, projects, role, tools you use — and I'll store each one in mem0."

Then if the user provides information manually, store each item via `mcp__mem0__add_memory`.

### 6. Error handling

- If any individual memory fails to import, log it and continue with the rest. Report failures at the end.
- If mem0 MCP is not configured, trigger the auto-setup flow from the main SKILL.md.
