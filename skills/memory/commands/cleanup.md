# /memory cleanup

Find and optionally remove stale or duplicate memories.

## Steps

### 1. Find stale memories

Call MCP **`get_memories`** with a date filter for memories older than 90 days:
- Filter: `{"AND": [{"user_id": "<user_id>"}, {"updated_at": {"lt": "<90_days_ago_ISO>"}}]}`

### 2. Find potential duplicates

For each of the most recent 20 memories, call MCP **`search_memories`** with the memory text as the query. If any result has a different ID but very similar text, flag it as a potential duplicate.

Keep this lightweight — do not search every memory. Focus on recent ones where duplicates are most likely.

### 3. Present findings

```
Memory Cleanup Report
─────────────────────
Stale memories (>90 days, no updates):  <N>
Potential duplicates:                    <M>

Stale memories:
  1. [YYYY-MM-DD] "<truncated text...>" (ID: <id>)
  2. [YYYY-MM-DD] "<truncated text...>" (ID: <id>)
  ...

Potential duplicates:
  1. "<text A>" ≈ "<text B>" (IDs: <id1>, <id2>)
  ...
```

### 4. Ask for confirmation

- "Would you like me to delete the stale memories? (y/n)"
- "Would you like me to merge the duplicates (keep the newer one)? (y/n)"

### 5. Execute deletions

Only after user confirms, call MCP **`delete_memory`** for each approved deletion.

Report: "Deleted N memories. Kept M. Current total: X."

If nothing to clean up: "Your memories look clean! No stale or duplicate memories found."
