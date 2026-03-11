# /memory config

View mem0 project configuration. All settings are managed via the mem0 dashboard.

## Steps

Tell the user:

```
mem0 Project Config
───────────────────
All project settings are managed at the mem0 dashboard:

  https://app.mem0.ai

From the dashboard you can:
  - View and set custom categories
  - View and set custom extraction instructions
  - Enable/disable graph memory
  - Manage API keys
  - View project usage and analytics
```

If the user asks about specific settings, explain what they do:

- **Custom categories**: Override the 15 default categories with your own. Mem0 auto-classifies every new memory into your categories. Good for coding: instructions, preferences, architecture, decisions, patterns, bugs, projects.
- **Custom instructions**: Natural language rules for what mem0 should extract and ignore. Example: "Extract architecture decisions. Ignore transient debug steps."
- **Graph memory**: Automatically tracks relationships between entities (people, tools, projects). Enable in dashboard under project settings.
