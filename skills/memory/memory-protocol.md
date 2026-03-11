---
name: memory-protocol
description: >
  Background memory behavior for Claude sessions. Guides when to proactively store and recall
  memories using mem0. Activates when working on coding tasks, making decisions, or when the
  user expresses preferences.
user-invocable: false
---

# Memory Protocol

This document defines when and how to use mem0 memory tools proactively during Claude Code sessions. These behaviors should happen automatically without the user explicitly asking.

## When to RECALL memories (call `search_memories`)

**At session start:**
- Search for memories related to the current project directory name
- Search for user preferences and instructions
- Use recalled context to inform your approach

**Before making decisions:**
- Before suggesting a technology, framework, or approach: search for prior decisions on similar topics
- Before writing code in a new area: search for architecture patterns and conventions

**When the user references past work:**
- "Remember when we..." or "Like we did before" → search for relevant context
- "The usual way" or "my preference" → search for preferences and instructions

## When to STORE memories (call `add_memory`)

**User preferences and instructions:**
- "I prefer X over Y" → store as preference
- "Always do X" / "Never do Y" → store as instruction
- "Use X for this project" → store as project decision
- Corrections to your behavior → store as instruction

**Architecture and decisions:**
- "Let's use X for the database" → store as architecture decision
- "We chose X because Y" → store as decision with rationale
- Design patterns discovered in the codebase → store as pattern

**Bug fixes and solutions:**
- Non-obvious root causes → store the problem + solution
- Workarounds for known issues → store for future reference

**Project context:**
- Key file paths and their purposes (when discovered, not obvious ones)
- Integration details (API endpoints, auth patterns, deployment targets)
- Team conventions not documented elsewhere

## When NOT to store

- Transient debugging steps (console.log statements, temporary test values)
- Generic/obvious coding knowledge (how to write a for loop)
- Information already in CLAUDE.md, README, or project documentation
- File contents (store what the file does, not its content)
- Sensitive data (API keys, passwords, tokens, personal data)

## How to store

When calling `add_memory`, provide:
- `data`: Clear, concise text describing the memory. Include context.
  - Good: "User prefers TypeScript with strict mode for all new projects"
  - Bad: "TypeScript"
- `user_id`: The configured default user ID
- `metadata`: Include `project` (current directory name) when project-specific

## Behavior guidelines

- **Be selective**: Store 2-5 memories per session, not every fact
- **Be concise**: Each memory should be one clear statement
- **Don't duplicate**: Search before storing to avoid duplicates
- **Don't interrupt**: Store memories silently unless the user asks about it
- **Recall naturally**: Weave recalled context into your responses without announcing "I found this in memory"
