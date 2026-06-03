#!/usr/bin/env bash
# Minimal assertions: each tool type yields its plain-English keyword.
set -u
HOOK="$(dirname "$0")/explain-permission.sh"
fail=0
check() { # <json> <expected-substring>
  out="$(printf '%s' "$1" | bash "$HOOK" 2>&1)"
  if printf '%s' "$out" | grep -qi "$2"; then echo "PASS: $2"; else echo "FAIL: expected '$2' in: $out"; fail=1; fi
}
check '{"tool_name":"Bash","tool_input":{"command":"rm -rf x"}}'   "runs a command on YOUR computer"
check '{"tool_name":"Write","tool_input":{"file_path":"a.txt"}}'   "creates or changes a file"
check '{"tool_name":"Edit","tool_input":{"file_path":"a.txt"}}'    "creates or changes a file"
check '{"tool_name":"WebFetch","tool_input":{"url":"http://x"}}'   "reads something from the internet"
check '{"tool_name":"mcp__magic__x","tool_input":{}}'             "connected service"
exit $fail
