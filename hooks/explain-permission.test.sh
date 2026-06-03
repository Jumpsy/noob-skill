#!/usr/bin/env bash
# Assertions: each tool yields valid JSON with permissionDecision "ask" and a
# plain-English reason containing the expected headline.
set -u
HOOK="$(dirname "$0")/explain-permission.sh"
fail=0
check() { # <json> <expected-substring>
  out="$(printf '%s' "$1" | bash "$HOOK")"
  printf '%s' "$out" | node -e "let s='';process.stdin.on('data',d=>s+=d);process.stdin.on('end',()=>{try{JSON.parse(s)}catch(e){console.log('FAIL: invalid JSON: '+s);process.exit(1)}})" || fail=1
  if printf '%s' "$out" | grep -q '"permissionDecision":"ask"' && printf '%s' "$out" | grep -qi "$2"; then
    echo "PASS: $2"
  else echo "FAIL: expected ask + '$2' in: $out"; fail=1; fi
}
check '{"tool_name":"Bash","tool_input":{"command":"rm -rf x"}}'   "Run a command"
check '{"tool_name":"Write","tool_input":{"file_path":"a/index.html"}}' "Create a file"
check '{"tool_name":"Edit","tool_input":{"file_path":"a.txt"}}'    "Change a file"
check '{"tool_name":"WebFetch","tool_input":{"url":"http://x"}}'   "Read the internet"
check '{"tool_name":"mcp__magic__x","tool_input":{}}'             "Use a service"
exit $fail
