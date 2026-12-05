#!/bin/sh
# Register the Rex community MCP server in user scope. ~/.claude.json is
# app-owned state (not chezmoi-managed), so patch just the one key idempotently.
set -eu

claude_json="$HOME/.claude.json"
[ -f "$claude_json" ] || exit 0
command -v jq >/dev/null 2>&1 || exit 0

tmp=$(mktemp)
jq '.mcpServers.superlogical = {
      "type": "http",
      "url": "https://www.superlogical.com/rex/community-mcp"
    }' "$claude_json" >"$tmp" && mv "$tmp" "$claude_json"
