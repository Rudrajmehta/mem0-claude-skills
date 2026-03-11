# /memory export [format]

Export all memories to a local file.

## Arguments

- `$1` (optional): format — `json` or `markdown` (default: `markdown`)

## Steps

### 1. Fetch all memories

Call MCP **`get_memories`** with the user's `user_id`. Paginate through all results if needed (page_size 100 per request).

### 2. Format output

**Markdown format** (`/memory export` or `/memory export markdown`):

```markdown
# mem0 Memory Export
Exported: YYYY-MM-DD HH:MM
User: <user_id>
Total: <N> memories

## Instructions
- [YYYY-MM-DD] <memory text>
- [YYYY-MM-DD] <memory text>

## Preferences
- [YYYY-MM-DD] <memory text>

## Architecture
...

## Uncategorized
- [YYYY-MM-DD] <memory text>
```

Group memories by category. Within each category, sort by created_at ascending.

**JSON format** (`/memory export json`):

Write the raw memory objects as a JSON array.

### 3. Write to file

Generate a filename: `mem0-export-YYYY-MM-DD.md` or `mem0-export-YYYY-MM-DD.json`

Write the file to the current working directory.

### 4. Report

```
Exported <N> memories to ./<filename>
View and manage your memories: https://app.mem0.ai
```
