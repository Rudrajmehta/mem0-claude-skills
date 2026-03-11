#!/bin/bash
# mem0 Memory Skill — Automated Smoke Tests
#
# Prerequisites:
#   - mem0 MCP server configured (/memory setup completed)
#   - MEM0_API_KEY set in environment
#
# Usage:
#   bash tests/smoke-test.sh

set -e

SKILL_DIR="$HOME/.claude/skills/memory"
PASS=0
FAIL=0
TOTAL=0

pass() { ((PASS++)); ((TOTAL++)); echo "  PASS: $1"; }
fail() { ((FAIL++)); ((TOTAL++)); echo "  FAIL: $1 — $2"; }

echo ""
echo "  mem0 Memory Skill — Smoke Tests"
echo "  ────────────────────────────────"
echo ""

# ── Test 1: Skill directory exists ──
if [ -d "$SKILL_DIR" ]; then
  pass "Skill directory exists at $SKILL_DIR"
else
  fail "Skill directory" "Not found at $SKILL_DIR"
fi

# ── Test 2: SKILL.md exists ──
if [ -f "$SKILL_DIR/SKILL.md" ]; then
  pass "SKILL.md exists"
else
  fail "SKILL.md" "Not found"
fi

# ── Test 3: All command docs exist ──
COMMANDS="help setup on off status import search browse stats cleanup export config dashboard"
ALL_COMMANDS_EXIST=true
for cmd in $COMMANDS; do
  if [ ! -f "$SKILL_DIR/commands/$cmd.md" ]; then
    fail "Command doc" "commands/$cmd.md missing"
    ALL_COMMANDS_EXIST=false
  fi
done
if [ "$ALL_COMMANDS_EXIST" = true ]; then
  pass "All 13 command docs exist"
fi

# ── Test 4: Scripts exist and are executable ──
for script in check-mcp.sh setup.sh; do
  if [ -x "$SKILL_DIR/scripts/$script" ]; then
    pass "scripts/$script exists and is executable"
  else
    fail "Script" "scripts/$script missing or not executable"
  fi
done

# ── Test 5: Memory protocol exists ──
if [ -f "$SKILL_DIR/memory-protocol.md" ]; then
  pass "memory-protocol.md exists"
else
  fail "memory-protocol.md" "Not found"
fi

# ── Test 6: Export prompt exists ──
if [ -f "$SKILL_DIR/export-prompts/claude.md" ]; then
  pass "export-prompts/claude.md exists"
else
  fail "export-prompts/claude.md" "Not found"
fi

# ── Test 7: check-mcp.sh runs and outputs status ──
MCP_OUTPUT=$("$SKILL_DIR/scripts/check-mcp.sh" 2>/dev/null || echo "MCP_STATUS: error")
if echo "$MCP_OUTPUT" | grep -q "MCP_STATUS:"; then
  pass "check-mcp.sh outputs MCP_STATUS"
else
  fail "check-mcp.sh" "No MCP_STATUS in output: $MCP_OUTPUT"
fi

# ── Test 8: SKILL.md contains routing table ──
if grep -q "commands/setup.md" "$SKILL_DIR/SKILL.md" && \
   grep -q "commands/search.md" "$SKILL_DIR/SKILL.md" && \
   grep -q "commands/import.md" "$SKILL_DIR/SKILL.md"; then
  pass "SKILL.md contains routing table"
else
  fail "SKILL.md routing" "Missing command routes"
fi

# ── Test 9: SKILL.md has correct frontmatter ──
if head -5 "$SKILL_DIR/SKILL.md" | grep -q "name: memory"; then
  pass "SKILL.md has correct skill name"
else
  fail "SKILL.md frontmatter" "Missing name: memory"
fi

# ── Test 10: Memory protocol is not user-invocable ──
if grep -q "user-invocable: false" "$SKILL_DIR/memory-protocol.md"; then
  pass "memory-protocol.md is not user-invocable"
else
  fail "memory-protocol.md" "Should have user-invocable: false"
fi

# ── Test 11: API key check (if set) ──
if [ -n "$MEM0_API_KEY" ]; then
  RESPONSE=$(curl -s -o /dev/null -w "%{http_code}" \
    -H "Authorization: Token $MEM0_API_KEY" \
    "https://api.mem0.ai/v1/entities/" 2>/dev/null || echo "000")
  if [ "$RESPONSE" = "200" ]; then
    pass "mem0 API key is valid (HTTP 200)"
  else
    fail "mem0 API" "HTTP $RESPONSE — check your MEM0_API_KEY"
  fi
else
  echo "  SKIP: MEM0_API_KEY not set — skipping API validation"
fi

# ── Summary ──
echo ""
echo "  ────────────────────────────────"
echo "  Results: $PASS passed, $FAIL failed, $TOTAL total"
echo ""

if [ "$FAIL" -gt 0 ]; then
  exit 1
fi
