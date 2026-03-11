# /memory stats

Show memory usage statistics.

## Steps

### 1. Fetch data

Call these MCP tools:
- **`get_memories`** with the user's `user_id` — to get all memories (paginate if needed)
- **`list_entities`** — to show all stored entities

### 2. Compute statistics

From the returned memories, compute:
- Total memory count
- Count by category (group by `categories` field)
- Count created in last 7 days vs older
- Most recent memory date
- Oldest memory date

From entities:
- Number of distinct users, agents, apps

### 3. Format output

```
mem0 Memory Statistics
──────────────────────
Total Memories:    <N>
Entities:          <N> users, <N> agents

By Category:
  preferences     <N>
  instructions    <N>
  architecture    <N>
  decisions       <N>
  projects        <N>
  patterns        <N>
  bugs            <N>
  other           <N>

Activity:
  Last 7 days:    <N> new memories
  Oldest memory:  YYYY-MM-DD
  Latest memory:  YYYY-MM-DD

Full dashboard: https://app.mem0.ai
```
