# mem0 Memory Skill — Manual QA Checklist

Run each test in Claude Code. Check the box when verified.

## Setup & Connection

- [ ] **Fresh install**: Run `bash install.sh` on a clean machine (or after removing `~/.claude/skills/memory/`). Verify all files are created correctly.
- [ ] **/memory setup**: Prompts for API key, registers MCP server via `claude mcp add`, outputs success message.
- [ ] **/memory setup** (idempotent): Running again when already configured says "already set up."
- [ ] **/memory status**: Shows MCP connected, memory count, user ID, link to dashboard.
- [ ] **/memory help**: Displays all subcommands with descriptions and examples.

## On/Off Toggle

- [ ] **/memory off**: Removes MCP server. Confirm with `claude mcp list` — no mem0 entry.
- [ ] After `/memory off`: Running `/memory search test` says "mem0 is not configured" instead of failing.
- [ ] **/memory on**: Re-registers MCP server. Confirm with `claude mcp list` — mem0 entry present.
- [ ] After restart: MCP tools functional again after `/memory on` + new session.

## Memory Operations

- [ ] **/memory search "test query"**: Returns results with memory text, category, date, ID. Or clean "no results" message.
- [ ] **/memory browse**: Shows 20 most recent memories.
- [ ] **/memory browse --category preferences**: Filters correctly, only shows preference memories.
- [ ] **/memory browse --since 2025-01-01**: Shows only memories after that date.
- [ ] **/memory stats**: Shows total count, category breakdown, entity counts, activity summary.
- [ ] **/memory dashboard**: Opens https://app.mem0.ai in browser.

## Import Flow

- [ ] **/memory import**: Displays the export prompt, instructs user to run in Claude.ai.
- [ ] After pasting valid export: Parses sections correctly, imports each entry, shows summary with counts per category.
- [ ] Check **app.mem0.ai**: Imported memories visible with correct categories and metadata.
- [ ] Malformed input: Graceful error message, suggests correct format.

## Export

- [ ] **/memory export**: Creates `mem0-export-YYYY-MM-DD.md` in current directory with all memories grouped by category.
- [ ] **/memory export json**: Creates `.json` file with raw memory objects.
- [ ] Exported file contents match what's shown on app.mem0.ai dashboard.

## Cleanup

- [ ] **/memory cleanup**: Identifies stale and duplicate memories, shows report.
- [ ] Confirms before deleting anything.
- [ ] With nothing to clean: Says "your memories look clean."

## Config

- [ ] **/memory config**: Shows current project settings.
- [ ] **/memory config categories**: Shows categories, offers to set defaults if none.
- [ ] **/memory config instructions**: Shows extraction instructions, offers to set coding-optimized defaults.

## Background Memory Protocol (Passive Behavior)

- [ ] **Session start**: In a new session on an existing project, Claude proactively searches mem0 for relevant context.
- [ ] **Preference stated**: Say "I prefer Prettier over ESLint for formatting." Claude stores it without being asked.
- [ ] **Decision made**: Say "Let's use PostgreSQL for this project." Claude stores the architecture decision.
- [ ] **Behavior correction**: Say "Don't use semicolons in TypeScript." Claude stores as instruction.
- [ ] **No spam**: Claude doesn't store trivial/transient information (debugging steps, obvious facts).

## Edge Cases

- [ ] No MEM0_API_KEY set: Setup prompts for it, other commands say "run /memory setup first."
- [ ] Invalid API key: Clear error message pointing to app.mem0.ai/dashboard/api-keys.
- [ ] Empty memory store: Stats shows 0, browse shows "no memories", search returns "no results."
- [ ] Very long memory text: Handles gracefully without truncation issues.
- [ ] Special characters in search query: Doesn't break MCP tool call.

---

**Tester**: _______________
**Date**: _______________
**Claude Code version**: _______________
**Issues found**: (list below)

1.
2.
3.
