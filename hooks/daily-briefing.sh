#!/usr/bin/env bash
# SessionStart hook: once per day, ask Claude to give a quick "Today in AI" briefing.
# Date-gated via ~/.noob/last-briefing.txt. Silent the rest of the day.
# Off-switch: if ~/.noob/no-briefing exists, never fires.
# Never blocks (always exits 0).
set -u
noob_dir="$HOME/.noob"
stamp="$noob_dir/last-briefing.txt"
off="$noob_dir/no-briefing"

mkdir -p "$noob_dir" 2>/dev/null

# respect the off switch
[ -f "$off" ] && exit 0

today="$(date +%F 2>/dev/null)"
[ -z "$today" ] && exit 0
last="$(head -1 "$stamp" 2>/dev/null | tr -d '[:space:]')"

# already briefed (or offered) today → stay quiet
[ "$last" = "$today" ] && exit 0

# mark today so we only fire once per day
printf '%s\n' "$today" > "$stamp" 2>/dev/null

# NOTE: keep this string free of double-quotes/newlines so the JSON stays valid.
ctx='Daily AI briefing (Noob Skill): this looks like the first session today. Before diving into the user request, give a short Today in AI briefing -- use WebSearch to find the most notable AI developments from the last few days, then 3-5 plain-English bullets, each with a one-line why-it-matters, cite sources briefly, and offer to go deeper on any. Keep it tight and beginner-friendly; let them type skip to move on, and if they immediately give you a task, shrink it to one line and offer it instead of forcing it. To turn this off forever, the user can say: stop the daily AI news.'

printf '{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"%s"}}\n' "$ctx"
exit 0
