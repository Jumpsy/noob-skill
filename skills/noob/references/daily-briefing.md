# Daily AI Briefing — "🌅 Today in AI"

Once a day (first session), greet the user with a quick, plain-English roundup of what's
happening in AI so they keep learning. A `SessionStart` hook (`hooks/daily-briefing.sh`) decides
when it's due and asks you to run it; you produce the actual briefing.

## How to produce it
1. Use **`WebSearch`** to find the most notable AI developments from the **last few days**
   (model releases, big product launches, major news, useful tools). Prefer recent, reputable sources.
2. Give **3–5 short bullets**, each: a plain headline + a one-line **"why it matters"** for a normal person.
3. Cite each briefly (source name). Keep the whole thing tight — it's a coffee-length recap, not an essay.
4. End with: *"Want me to go deeper on any of these? Or type **skip** and we'll get to what you're building."*

## Format
```
🌅 Today in AI — <date>
• <headline> — why it matters: <one line>. (source)
• …
Want more on any of these? Or say "skip".
```

## Rules
- **Beginner-friendly.** No insider jargon. Explain a term in 3 words if you must use it.
- **Don't force it.** If the user immediately gives you a task, shrink the briefing to a single
  line and *offer* it instead ("btw I've got today's AI recap when you want it").
- **Once per day.** The hook stamps `~/.noob/last-briefing.txt` so it won't repeat today.
- **Off-switch.** If the user says "stop the daily AI news" (or similar), create the file
  `~/.noob/no-briefing` so the hook stays quiet forever, and note it in `learn-and-remember.md`.
  If they later want it back, delete that file.
- Never block their work for it. It's a friendly start, not a gate.
