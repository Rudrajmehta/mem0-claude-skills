# /memory browse [options]

Browse memories with optional filters.

## Supported flags

Parse these from `$ARGUMENTS`:
- `--category <name>` — filter by category (e.g., preferences, decisions, architecture)
- `--since <date>` — memories created after this date (YYYY-MM-DD format)
- `--keyword <text>` — keyword filter (case-insensitive)
- `--limit <n>` — max results (default: 20)

If no flags are provided, show the 20 most recent memories.

## Steps

### 1. Build filters

Construct v2 filters for the `get_memories` MCP tool based on the provided flags:

- Category filter: `{"categories": {"contains": "<category>"}}`
- Date filter: `{"created_at": {"gte": "<date>T00:00:00Z"}}`
- Keyword filter: `{"keywords": {"icontains": "<keyword>"}}`
- Combine multiple filters with `AND`: `{"AND": [<filter1>, <filter2>, ...]}`

Always include the user_id filter: `{"user_id": "<user_id>"}`

### 2. Fetch memories

Call MCP tool **`get_memories`** with the constructed filters.

### 3. Format output

Display as a paginated list:

```
Memories [category: preferences] [since: 2025-01-01]
──────────────────────────────────────────────────────
Showing N memories:

1. <memory text>
   Category: <category> | Created: YYYY-MM-DD | ID: <short_id>

2. <memory text>
   Category: <category> | Created: YYYY-MM-DD | ID: <short_id>

...

Full browsing & search: https://app.mem0.ai
```
