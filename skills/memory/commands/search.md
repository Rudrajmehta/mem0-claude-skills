# /memory search <query>

Semantic search across stored memories.

## Steps

### 1. Extract query

The search query is everything after "search" in the arguments: `$ARGUMENTS` with the first word ("search") removed.

If no query is provided, ask the user what they want to search for.

### 2. Search memories

Call MCP tool **`search_memories`** with:
- `query`: the user's search text
- `user_id`: the configured default user ID

### 3. Format results

Display results as a clean numbered list:

```
Search: "<query>"
Found N memories:

1. [category] <memory text>
   Created: YYYY-MM-DD | ID: <short_id>

2. [category] <memory text>
   Created: YYYY-MM-DD | ID: <short_id>

...
```

If no results found:
```
No memories found for "<query>".
Tip: Try broader search terms, or browse by category with /memory browse --category <name>
```
