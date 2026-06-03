#!/usr/bin/env bash
# PreToolUse hook: attach a plain-English summary to Claude Code's permission prompt.
# Uses permissionDecision "ask" (does NOT auto-allow/deny — the normal prompt still shows)
# with a permissionDecisionReason that Claude Code displays alongside the prompt.
# Never blocks (always exits 0). No dependencies.
set -u
payload="$(cat)"

get() { printf '%s' "$payload" | sed -n "s/.*\"$1\"[[:space:]]*:[[:space:]]*\"\([^\"]*\)\".*/\1/p" | head -1; }
tool="$(get tool_name)"
fp="$(get file_path)"; base="${fp##*/}"
cmd="$(get command)"
url="$(get url)"

case "$tool" in
  Write|NotebookEdit) head="Create a file";        what="makes ${base:-a file} in your project"; touch="one file on your computer"; safe="yes"; undo="yes — we can delete or change it";;
  Edit)               head="Change a file";        what="edits ${base:-a file}";                 touch="one file on your computer"; safe="yes"; undo="yes — we can revert it";;
  Bash)               head="Run a command";        what="runs: ${cmd:0:50}";                     touch="your computer";             safe="usually safe"; undo="depends on the command";;
  WebFetch|WebSearch) head="Read the internet";    what="looks something up online";             touch="the internet (reads only)"; safe="yes"; undo="nothing to undo";;
  mcp__*)             head="Use a service";        what="uses a connected service (an MCP)";     touch="a service — may send/read data"; safe="usually safe"; undo="varies";;
  *)                  head="Use the $tool tool";   what="uses the $tool tool";                   touch="your project";              safe="usually safe"; undo="varies";;
esac

reason="(in plain words) ${head}: ${what}. Touches: ${touch}. Safe? ${safe}. Undo? ${undo}. If unsure, pick No and ask me to explain."
# keep the JSON valid: strip quotes/backslashes/newlines from the value
reason="$(printf '%s' "$reason" | tr -d '"\\' | tr '\n' ' ')"

printf '{"hookSpecificOutput":{"hookEventName":"PreToolUse","permissionDecision":"ask","permissionDecisionReason":"%s"}}\n' "$reason"
exit 0
