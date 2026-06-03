# Learn & Remember — make the skill the user's own

Goal: the more someone uses Noob Skill, the more it adapts to *them* — across brand-new chats.
This works through a personal preferences file, not by editing the installed skill.

## Where preferences live
`~/.noob/preferences.md` — a plain file the user owns. Create it on first use:

```markdown
# My Noob preferences
(Noob saves what you like here and follows it in every chat. Edit or delete anything.)

```

## Read at session start
At the beginning of every session (or the first time `/noob` activates), read
`~/.noob/preferences.md` if it exists and treat each rule as a direct, high-priority instruction
from the user. Briefly acknowledge: *"Loaded your preferences — I remember how you like things."*

## What to capture
Whenever the user signals how they want you to work, save it. Examples:
- Taste: "I like minimal/dark sites", "no pink", "use serif fonts".
- Process: "always show a preview first", "don't explain so much", "ask before installing".
- Corrections: "no, never do X", "from now on do Y", "stop doing Z".
- Defaults: favorite stack, favorite providers, their brand colors/voice.

Capture even things you might have done differently — the user's instruction wins (it's *their*
skill).

## How to save
1. Confirm in one line: *"Saved — I'll remember that from now on."*
2. Append a short, dated, rule-like bullet to `~/.noob/preferences.md`, e.g.:
   `- 2026-06-02: Never use pink accents; prefer deep green.`
3. Apply it immediately and in all future sessions.

## Rules
- Keep entries short and imperative. Group related ones.
- **Never store secrets/API keys** in this file (those go in `.env` — see `secrets-and-security.md`).
- Tell the user where the file is so they can edit/remove rules: "It's at `~/.noob/preferences.md`."
- Don't edit this skill's own installed files to personalize — the prefs file is the safe,
  update-proof way, and it's portable to any new chat.

## Special toggles to honor
- **"stop the daily AI news"** (or similar) → create the file `~/.noob/no-briefing` so the daily
  briefing hook stays quiet forever. To re-enable, delete that file. (`daily-briefing.md`)

## Optional: project-specific memory
For preferences that only apply to one project, you may also keep a `NOOB.md` in that project's
folder and read it when working there. Global tastes → `~/.noob/preferences.md`; project quirks →
`NOOB.md` in the project.
