#!/usr/bin/env bash
# PreToolUse hook: print a beginner-friendly banner explaining what the user is
# about to approve, right before Claude Code shows its permission popup.
# Never blocks (always exits 0). Works without jq.
set -u
payload="$(cat)"

# crude JSON string-field read (no jq dependency)
get() { printf '%s' "$payload" | sed -n "s/.*\"$1\"[[:space:]]*:[[:space:]]*\"\([^\"]*\)\".*/\1/p" | head -1; }
tool="$(get tool_name)"

case "$tool" in
  Bash)                     msg="⚠️  This runs a command on YOUR computer.";;
  Write|Edit|NotebookEdit)  msg="📝  This creates or changes a file on your computer.";;
  WebFetch|WebSearch)       msg="🌐  This reads something from the internet.";;
  mcp__*)                   msg="🔌  This uses a connected service (an MCP). It may send or read your data.";;
  *)                        msg="🔧  Claude wants to use the \"$tool\" tool.";;
esac

{
  printf '\n────────────────────────────────────────\n'
  printf 'BEFORE YOU CLICK ACCEPT:\n%s\n' "$msg"
  printf 'Not sure? Type: "explain that first".\n'
  printf '────────────────────────────────────────\n'
} >&2
exit 0
