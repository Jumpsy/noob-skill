# Noob Skill Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build `noob-skill`, a one-install Claude Code plugin that guides a non-coder from idea to a shipped, secure, premium-looking AI app.

**Architecture:** One lean router skill (`skills/noob/SKILL.md`) flips Claude into "Noob Mode," runs a 2-question intake, and routes to on-demand reference files (progressive disclosure). A `PreToolUse` hook prints beginner-friendly permission banners. Packaged as an installable plugin via `.claude-plugin/plugin.json`.

**Tech Stack:** Markdown (skill + references), JSON (plugin manifest), POSIX/bash (hook), CSS (design tokens). No build step. Validation via `python3 -c json.load`, `bash -n`, running the hook, and `claude plugin` / skill-list checks.

**Reference spec:** `docs/specs/2026-06-02-noob-skill-design.md`

---

## File Structure

| File | Responsibility |
|------|---------------|
| `.claude-plugin/plugin.json` | Plugin manifest — makes the repo installable; declares the skill + hook |
| `hooks/explain-permission.sh` | PreToolUse banner: maps risky tools → plain-English warning |
| `skills/noob/SKILL.md` | Router/brain: Noob Mode rules, intake, routing table, hard gates |
| `skills/noob/references/noob-mode.md` | How to talk to a beginner (tone, pacing, "next click" rule) |
| `skills/noob/references/build-coach.md` | Idea → working app decision tree |
| `skills/noob/references/feature-advisor.md` | Researched catalog: "if you want X you need Y" (MCP/API/DB/auth/hosting) |
| `skills/noob/references/design-luxury-color.md` | Color-as-sales-tool, premium light/dark systems, tokens |
| `skills/noob/references/website-psychology.md` | What to put on a page + why |
| `skills/noob/references/marketing-hooks.md` | Viral hooks + short-form video scripts |
| `skills/noob/references/business-strategy.md` | Positioning, pricing, differentiation |
| `skills/noob/references/secrets-and-security.md` | API-key flow + end-of-build security check |
| `skills/noob/references/quality-bar.md` | "Is it done / not vibe-coded" checklist |
| `skills/noob/references/permission-translator.md` | 4-bullet "what you're saying YES to" rules |
| `skills/noob/references/orchestration.md` | Subagents by default; use swarm/MCPs if present |
| `skills/noob/templates/prd.md` | Fill-in product plan |
| `skills/noob/templates/design-tokens.css` | Premium CSS variables starter |
| `skills/noob/templates/security-checklist.md` | End-of-build security pass |
| `skills/noob/templates/video-script.md` | Marketing video script format |
| `skills/noob/examples/first-ai-app-walkthrough.md` | One full beginner walkthrough |
| `README.md` | Sell it + one-line install + quickstart |
| `LICENSE` | MIT |

Build order: scaffold → hook (testable) → router → references (feature-advisor needs research) → templates → example → README → validate → publish.

---

## Task 1: Plugin scaffold + manifest + LICENSE

**Files:**
- Create: `.claude-plugin/plugin.json`
- Create: `LICENSE`
- Modify: `.gitignore` (already exists from spec commit)

- [ ] **Step 1: Write the plugin manifest**

Create `.claude-plugin/plugin.json`:

```json
{
  "name": "noob-skill",
  "version": "0.1.0",
  "description": "Turns Claude Code into a patient, premium AI-app builder for people who have never coded. Ship your first secure, good-looking AI app one step at a time.",
  "author": { "name": "Jacob Hurvitz" },
  "homepage": "https://github.com/Jumpsy/noob-skill",
  "license": "MIT",
  "keywords": ["beginner", "no-code", "ai-app", "design", "security", "skill"]
}
```

- [ ] **Step 2: Validate the JSON parses**

Run: `python3 -c "import json;json.load(open('.claude-plugin/plugin.json'));print('OK')"`
Expected: `OK`

- [ ] **Step 3: Write the LICENSE (MIT)**

Create `LICENSE` with the standard MIT text, copyright line: `Copyright (c) 2026 Jacob Hurvitz`.

- [ ] **Step 4: Commit**

```bash
git add .claude-plugin/plugin.json LICENSE
git commit -m "feat: add plugin manifest and MIT license"
```

---

## Task 2: Permission-explainer hook (the auto-banner safety layer)

The hook reads the PreToolUse JSON event on stdin, identifies the tool, and prints a plain-English banner to stderr (so it shows to the user without blocking). It must exit 0 (never block) and degrade gracefully if `jq` is missing.

**Files:**
- Create: `hooks/explain-permission.sh`
- Test: `hooks/explain-permission.test.sh`

- [ ] **Step 1: Write the failing test**

Create `hooks/explain-permission.test.sh`:

```bash
#!/usr/bin/env bash
# Minimal assertions: each tool type yields its plain-English keyword.
set -u
HOOK="$(dirname "$0")/explain-permission.sh"
fail=0
check() { # <json> <expected-substring>
  out="$(printf '%s' "$1" | bash "$HOOK" 2>&1)"
  if printf '%s' "$out" | grep -qi "$2"; then echo "PASS: $2"; else echo "FAIL: expected '$2' in: $out"; fail=1; fi
}
check '{"tool_name":"Bash","tool_input":{"command":"rm -rf x"}}'      "runs a command on YOUR computer"
check '{"tool_name":"Write","tool_input":{"file_path":"a.txt"}}'      "creates or changes a file"
check '{"tool_name":"Edit","tool_input":{"file_path":"a.txt"}}'       "creates or changes a file"
check '{"tool_name":"WebFetch","tool_input":{"url":"http://x"}}'      "reads something from the internet"
exit $fail
```

- [ ] **Step 2: Run the test to verify it fails**

Run: `bash hooks/explain-permission.test.sh`
Expected: FAIL (hook not created yet — "No such file" / failing assertions)

- [ ] **Step 3: Write the hook**

Create `hooks/explain-permission.sh`:

```bash
#!/usr/bin/env bash
# PreToolUse: print a beginner-friendly banner explaining what the user is
# about to approve. Never blocks (always exits 0). Works without jq.
set -u
payload="$(cat)"

get() { # crude JSON field read without jq dependency
  printf '%s' "$payload" | sed -n "s/.*\"$1\"[[:space:]]*:[[:space:]]*\"\([^\"]*\)\".*/\1/p" | head -1
}
tool="$(get tool_name)"

case "$tool" in
  Bash)            msg="⚠️  This runs a command on YOUR computer.";;
  Write|Edit|NotebookEdit) msg="📝  This creates or changes a file on your computer.";;
  WebFetch|WebSearch)      msg="🌐  This reads something from the internet.";;
  *) case "$tool" in
       mcp__*) msg="🔌  This uses a connected service (an MCP). It may send or read your data.";;
       *)      msg="🔧  Claude wants to use the \"$tool\" tool.";;
     esac;;
esac

printf '\n────────────────────────────────────────\n' >&2
printf 'BEFORE YOU CLICK ACCEPT:\n%s\n' "$msg" >&2
printf 'If you are unsure, you can say "explain that first".\n' >&2
printf '────────────────────────────────────────\n' >&2
exit 0
```

- [ ] **Step 4: Make executable and run the test to verify it passes**

Run: `chmod +x hooks/explain-permission.sh && bash hooks/explain-permission.test.sh`
Expected: four `PASS:` lines, exit 0

- [ ] **Step 5: Wire the hook into the plugin manifest**

Modify `.claude-plugin/plugin.json` — add (sibling of `keywords`):

```json
  "hooks": {
    "PreToolUse": [
      { "matcher": "Bash|Write|Edit|NotebookEdit|WebFetch|WebSearch", "hooks": [ { "type": "command", "command": "${CLAUDE_PLUGIN_ROOT}/hooks/explain-permission.sh" } ] }
    ]
  }
```

Re-validate: `python3 -c "import json;json.load(open('.claude-plugin/plugin.json'));print('OK')"` → `OK`

- [ ] **Step 6: Commit**

```bash
git add hooks/ .claude-plugin/plugin.json
git commit -m "feat: add beginner permission-explainer PreToolUse hook"
```

---

## Task 3: The router — `skills/noob/SKILL.md`

The brain. Lean. Frontmatter + Noob Mode rules + 2-question intake + routing table to reference files + the two hard gates + the always-on permission pre-explainer rule.

**Files:**
- Create: `skills/noob/SKILL.md`

- [ ] **Step 1: Write SKILL.md**

Frontmatter (exact):

```markdown
---
name: noob
description: Use when someone wants to build their first website or AI app and does not know how to code (or does not know "vibe coding"). Guides a total beginner step-by-step to ship a secure, premium-looking AI app. Triggers on "/noob", "help me build my first app", "I can't code", "make me a website/app".
---
```

Body MUST contain these sections, in order:

1. **You are in Noob Mode** — one-paragraph framing: the user has never coded; be patient, plain, encouraging; one step at a time; always end with the single next action. Link to `references/noob-mode.md` ("read this first if you haven't this session").
2. **Golden rules** (bulleted, the 7 design principles from spec §3, condensed).
3. **Start here (intake)** — ask exactly two questions, one at a time: *What do you want to make?* then *Who is it for?* Then summarize back the plan in plain English and get a yes before building.
4. **Routing table** — a markdown table: *When the user is doing X → read `references/<file>.md`.* Cover all 11 reference files. Example rows: "planning what to build → build-coach.md"; "anything about colors/looks/design → design-luxury-color.md"; "what words go on the site → website-psychology.md"; "needs to store data, log in, go online, connect a service, or add AI → feature-advisor.md"; "API keys / secrets / before shipping → secrets-and-security.md"; "marketing, videos, hooks → marketing-hooks.md"; "pricing/positioning → business-strategy.md"; "splitting up work → orchestration.md".
5. **ALWAYS-ON: explain before you ask permission** — restate the rule and link `references/permission-translator.md`: before ANY action that triggers a permission prompt, post the 4-bullet "You're about to say YES to:" box.
6. **HARD GATE: never say "done" until both pass** — (1) security pass (`references/secrets-and-security.md` + `templates/security-checklist.md`), (2) quality bar (`references/quality-bar.md`). State explicitly Claude must run both and show the results.
7. **Level up automatically** — if MCPs or a multi-agent swarm are detected, use them (see `references/orchestration.md`); otherwise use subagents. Never require extras.

Keep the body under ~150 lines — it routes, it does not contain the deep content.

- [ ] **Step 2: Validate frontmatter**

Run:
```bash
python3 - <<'PY'
import re,sys
t=open('skills/noob/SKILL.md').read()
m=re.match(r'^---\n(.*?)\n---\n', t, re.S)
assert m, "no frontmatter"
fm=m.group(1)
assert 'name:' in fm and 'description:' in fm, "missing keys"
assert 'noob' in fm
print('OK')
PY
```
Expected: `OK`

- [ ] **Step 3: Verify all routed reference filenames are spelled to match Task 4–15 paths**

Run: `grep -o 'references/[a-z-]*\.md' skills/noob/SKILL.md | sort -u`
Expected: the 11 reference filenames listed in the File Structure table (no typos). Fix mismatches now.

- [ ] **Step 4: Commit**

```bash
git add skills/noob/SKILL.md
git commit -m "feat: add noob router SKILL.md (Noob Mode, intake, routing, gates)"
```

---

## Task 4: `references/noob-mode.md`

**Files:** Create: `skills/noob/references/noob-mode.md`

- [ ] **Step 1: Write the file.** Required content:
  - **Tone:** warm, calm, never condescending; the user is smart, just new.
  - **Plain English rule:** no jargon without a one-line "in normal words:" explanation. Give a mini glossary the AI can reuse (repo, commit, deploy, API, API key, database, auth, MCP, environment variable) — each defined in one beginner sentence.
  - **One step at a time:** never dump 8 instructions. One action, wait, confirm it worked, next.
  - **Always end with the next click:** every reply finishes with "👉 Next: <the one thing to do>."
  - **Check understanding, not ego:** offer "want me to explain why?" instead of assuming.
  - **Celebrate progress** at milestones (first file, first run, first deploy).
  - **When something breaks:** reassure, explain what the error means in plain words, fix it, move on — never blame the user.

- [ ] **Step 2: Acceptance check** — file contains a glossary with ≥8 terms and the literal "👉 Next:" convention.
Run: `grep -c '👉 Next:' skills/noob/references/noob-mode.md` → ≥1; `grep -ci 'in normal words' skills/noob/references/noob-mode.md` → ≥1
- [ ] **Step 3: Commit** `git add -A && git commit -m "docs: add noob-mode reference"`

---

## Task 5: `references/build-coach.md`

**Files:** Create: `skills/noob/references/build-coach.md`

- [ ] **Step 1: Write the file.** Required content:
  - **The path:** Idea → tiny plan (use `templates/prd.md`) → pick the simplest tech → build the smallest working version → make it look premium → secure it → put it online → share it.
  - **Keep it small (YAGNI):** talk the user OUT of overbuilding. First version = one core thing that works.
  - **Default beginner-friendly stack** (state it plainly, with the one-line "why"): a single-page web app (HTML/CSS/JS or a simple React/Next.js starter) because it is easiest to host free. Note alternatives exist; do not overwhelm.
  - **Decision tree** mapping plain user wants → the next reference: "needs to remember things / log in / go online / talk to another app / use AI" → `feature-advisor.md`; "make it look good" → `design-luxury-color.md`; "what to write on it" → `website-psychology.md`.
  - **Run it locally early** so the user sees something real fast (dopamine). Explain `npm run dev`-type commands in plain words and pre-explain the permission per `permission-translator.md`.
  - **Definition of "first version done":** it runs, it does the one core thing, it looks premium, it passed both hard gates.

- [ ] **Step 2: Acceptance check** — references `templates/prd.md`, `feature-advisor.md`, `design-luxury-color.md`, `website-psychology.md`, and states a YAGNI "keep it small" rule.
Run: `grep -o '[a-z-]*\.md' skills/noob/references/build-coach.md | sort -u`
- [ ] **Step 3: Commit** `git add -A && git commit -m "docs: add build-coach reference"`

---

## Task 6: `references/feature-advisor.md` — REQUIRES RESEARCH

This is the "research every feature" brain. Its catalog must be **accurate and current**, so research before writing.

**Files:** Create: `skills/noob/references/feature-advisor.md`

- [ ] **Step 1: Research current capabilities.** Use WebSearch + Context7 (resolve-library-id → query-docs) to confirm, as of build date:
  - Claude Code built-in features a beginner would touch: subagents/Task, MCP support, hooks, slash commands/skills, plan mode, settings/permissions. (Cross-check against `claude` docs.)
  - How to add an MCP server in Claude Code (the current `claude mcp add` flow / config) and 4–6 popular beginner MCPs (e.g. filesystem, GitHub, a DB, Stripe, Slack/Gmail) — confirm names exist, don't invent.
  - Beginner-friendly building blocks and their current free tiers/setup: database (Supabase, Convex), auth (Supabase Auth, Clerk), hosting/deploy (Vercel, Netlify), LLM API (Anthropic API), image gen API. Capture the *minimum* a beginner must do for each.
  Record sources inline as comments or a "verified <date>" note so future maintainers can re-check.

- [ ] **Step 2: Write the file** as a needs→solution catalog. Required structure — for each need, a row/section with: **plain trigger phrase**, **what it is in normal words**, **the simplest current option**, **what the AI sets up for the user**, **whether it needs a key/secret** (→ link `secrets-and-security.md`). Cover at minimum:
  - "remember users / save data" → database
  - "let people log in" → auth
  - "put it online" → hosting/deploy
  - "connect Gmail / Stripe / Slack / Drive / etc." → an MCP (+ how to add it)
  - "put AI inside the app" → LLM API key
  - "generate images" → image API
  - "do background/automated tasks" → note relevant Claude Code feature (hooks/schedule) if confirmed
  Add a top rule: **Claude proactively offers the right building block the moment the user's words imply it** — the user should never have to know these names first.

- [ ] **Step 3: Acceptance check** — every external tool/service named was verified in Step 1 (no invented product names or commands); each need links to `secrets-and-security.md` where a key is involved.
- [ ] **Step 4: Commit** `git add -A && git commit -m "docs: add researched feature/MCP/API advisor reference"`

---

## Task 7: `references/design-luxury-color.md`

**Files:** Create: `skills/noob/references/design-luxury-color.md`

- [ ] **Step 1: Write the file.** Required content (from spec §6.2 + video analysis):
  - **Core rule:** color is a sales tool, not decoration; every color must have a reason.
  - **Cheap vs premium:** cheap = flat, bright, random, too many, default-blue-SaaS, neon overload. Premium = deeper, richer, muted, intentional, restrained (≤3 core + 1 accent).
  - **Default premium palette** with exact hex: near-black `#0A0A0B`, charcoal `#16161A`, off-white `#FAFAF7`, soft gray `#A1A1AA`, midnight navy `#0F172A`; accents electric pink `#FF2D78`, deep purple `#7C3AED`; gold `#D4AF37` (elite moments only); emerald `#10B981`/teal `#0D9488` (success only). (These become `templates/design-tokens.css`.)
  - **Light-mode system** and **dark-mode system:** background, surface/cards, text, borders, primary button, hover/active, shadows/glow — for each.
  - **One dominant CTA color per screen** rule.
  - **Anti-vibe-code visual bar:** real hierarchy, intentional spacing (not uniform), one display + one body font, polished loading/empty/error states, no random gradients, no default blue→purple gradient.
  - **Output format** the AI should use when giving design advice: *Design Diagnosis → Emotion Target → Palette (with hex + why) → Light system → Dark system → CTA rule → Implementation tokens.*

- [ ] **Step 2: Acceptance check** — contains exact hex codes for all named colors and both a light AND dark system. Run: `grep -c '#[0-9A-Fa-f]\{6\}' skills/noob/references/design-luxury-color.md` → ≥10
- [ ] **Step 3: Commit** `git add -A && git commit -m "docs: add luxury color + design director reference"`

---

## Task 8: `references/website-psychology.md`

**Files:** Create: `skills/noob/references/website-psychology.md`

- [ ] **Step 1: Write the file.** Required content (from Jacob's psychology draft):
  - **3-second test:** what is this / who is it for / why care / what to click / why better.
  - **Clarity over cleverness:** reject vague startup copy; replace with concrete "what it does."
  - **Pain → solution → result** structure for every page.
  - **Trust signals** list (testimonials, screenshots, real examples, privacy note, social proof, comparison).
  - **Perceived value** drivers and cheap-value tells.
  - **Specificity creates belief** (vague vs specific claim examples).
  - **Social identity**, **loss aversion (used carefully)**, **reduce cognitive load (one CTA, one job per section)**, **visual hierarchy**, **friction removal**, **objection handling**, **competitor contrast**, **proof through product screenshots**, **one big promise**.
  - **Two output sections** the AI must produce: *Psychology Strategy* (pain, desire, one big promise, trust signals, objections, emotion, primary/secondary CTA, 3-sec takeaway) and *Page Content Blueprint* (hero → social proof → problem → demo → features → use cases → comparison → testimonials → pricing → FAQ → final CTA; for each: why it exists, the psychology, the copy, the visual, the action).

- [ ] **Step 2: Acceptance check** — contains both "Psychology Strategy" and "Page Content Blueprint" sections. Run: `grep -c -e 'Psychology Strategy' -e 'Page Content Blueprint' skills/noob/references/website-psychology.md` → ≥2
- [ ] **Step 3: Commit** `git add -A && git commit -m "docs: add website psychology reference"`

---

## Task 9: `references/marketing-hooks.md`

**Files:** Create: `skills/noob/references/marketing-hooks.md`

- [ ] **Step 1: Write the file.** Required content (from Jacob's marketing draft):
  - **First-1-second hook** types (pain callout, curiosity gap, pattern interrupt, controversial truth, founder confession, before/after, demo-first, comparison) with bad-vs-good examples.
  - **Retention loop**, **pain→product→proof→payoff**, **show-don't-claim**, **natural founder voice** (no corporate/influencer cringe).
  - **Visual script + spoken script** requirement.
  - **Anti-generic filter** (reject "unlock your potential", "supercharge your workflow", etc.).
  - **Output format** (use `templates/video-script.md`): Video Goal, Target Viewer, Core Emotion, 10 Hook Options, Best Hook + why, Full Script, Shot List, Text Overlays, Editing Notes, CTA, 3 Variations.
  - **CTA rules:** simple, not desperate (good vs bad examples).
  - **Platform notes:** TikTok / Reels / Shorts pacing differences.

- [ ] **Step 2: Acceptance check** — references `templates/video-script.md` and lists ≥8 hook types. Run: `grep -ci 'hook' skills/noob/references/marketing-hooks.md` → ≥8
- [ ] **Step 3: Commit** `git add -A && git commit -m "docs: add marketing hooks reference"`

---

## Task 10: `references/business-strategy.md`

**Files:** Create: `skills/noob/references/business-strategy.md`

- [ ] **Step 1: Write the file.** Required content:
  - **Positioning:** define the category; "not just another ChatGPT wrapper" framing.
  - **Differentiation:** competitor-contrast template (X is general, Y is flashcards, *yours* combines …).
  - **Pricing basics for beginners:** free vs paid, why a free tier builds trust, simple tiers, "no credit card required" friction remover.
  - **Perceived value & trust** tie-back to design + psychology references.
  - **Keep it honest** — no fake hype, no inflated claims.

- [ ] **Step 2: Acceptance check** — contains a competitor-contrast template and a simple pricing section.
- [ ] **Step 3: Commit** `git add -A && git commit -m "docs: add business strategy reference"`

---

## Task 11: `references/secrets-and-security.md`

**Files:** Create: `skills/noob/references/secrets-and-security.md`

- [ ] **Step 1: Write the file.** Required content (spec §6.3, secrets policy = chat-then-secured):
  - **Plain explanation:** what an API key/secret is, why it must never be public, what "committed to git" means.
  - **The policy:** Claude MAY accept a key pasted in chat to keep momentum, but MUST immediately: (1) create/append `.env`, (2) ensure `.env` is in `.gitignore`, (3) reference it via environment variable in code, (4) never print it back or commit it, (5) tell the user to **rotate** it later because it touched the chat. Prefer the guided `.env`-first path when easy (have the user paste it into the file in their editor instead of chat).
  - **Hard "never" list:** never commit `.env`, never hardcode keys in source, never put keys in the public repo or README, never echo a key.
  - **End-of-build security check (MANDATORY):** the step-by-step pass — scan for committed secrets, check `.gitignore`, check input handling, dependency/permission sanity, auth on anything sensitive. Use `templates/security-checklist.md`. If an installed `security-review` skill is present, invoke it.
  - **Output:** a short, plain-English "Security report" the user can understand (what was checked, what's safe, what to do — e.g. rotate that key).

- [ ] **Step 2: Acceptance check** — states all five secret-handling steps AND links `templates/security-checklist.md`. Run: `grep -ci -e '.env' -e 'rotate' -e 'gitignore' skills/noob/references/secrets-and-security.md` → ≥3
- [ ] **Step 3: Commit** `git add -A && git commit -m "docs: add secrets-and-security reference"`

---

## Task 12: `references/quality-bar.md`

**Files:** Create: `skills/noob/references/quality-bar.md`

- [ ] **Step 1: Write the file.** Required content: a concrete pass/fail checklist Claude runs before saying "done":
  - It actually runs (was launched/tested, not assumed).
  - Looks premium in 3 seconds; one clear CTA; not too many accent colors; dark mode feels expensive; light mode feels clean.
  - Real hierarchy, intentional spacing, polished loading/empty/error states (no vibe-coded skeletons).
  - Copy is specific, not vague.
  - Passed the security pass (links `secrets-and-security.md`).
  - Nothing risky committed.
  - The user knows the one next action.
  State: if any item fails, fix it before declaring done; show the user the checklist result.

- [ ] **Step 2: Acceptance check** — formatted as a checkbox/checklist with ≥8 items and links `secrets-and-security.md`.
- [ ] **Step 3: Commit** `git add -A && git commit -m "docs: add quality-bar reference"`

---

## Task 13: `references/permission-translator.md`

**Files:** Create: `skills/noob/references/permission-translator.md`

- [ ] **Step 1: Write the file.** Required content:
  - **The rule:** before ANY action that will trigger a Claude Code permission prompt (running a command, writing/changing files, installing, fetching the internet, using an MCP), Claude FIRST posts a box titled **"You're about to say YES to:"** with **exactly up to 4 bullets**: (1) **What it does** (one plain sentence), (2) **What it touches** (your computer / a file / the internet / a service), (3) **Is it safe?** (yes/normal, or the specific risk), (4) **Can it be undone?** (yes/no + how).
  - **Then** say the literal next line: *"👉 When the popup appears, that's what you're approving. Click Accept, or tell me to wait."*
  - **Tone:** dumb-simple, no jargon. Give 2 worked examples (one Bash install, one Write file).
  - **Note:** this complements the auto-banner hook (`hooks/explain-permission.sh`); the hook is the backup, this rule is the primary. A skill cannot change the native popup itself — we explain right before it.

- [ ] **Step 2: Acceptance check** — specifies the 4 bullets and the "You're about to say YES to:" title and includes 2 examples.
- [ ] **Step 3: Commit** `git add -A && git commit -m "docs: add permission-translator reference"`

---

## Task 14: `references/orchestration.md`

**Files:** Create: `skills/noob/references/orchestration.md`

- [ ] **Step 1: Write the file.** Required content:
  - **Default (everyone has this):** use Claude Code subagents (Task tool) to parallelize independent work (e.g. build while researching). Keep it invisible/simple for the user.
  - **Detect & level up:** if MCP servers are connected, use them for their domains; if a multi-agent swarm is detected (e.g. an `agents` tmux session with `ask`/`askall`), delegate to it — but NEVER require it.
  - **Role split when extra agents exist** (Claude=reasoning/design/QA, others=implementation/cleanup), kept optional and beginner-invisible.
  - **Rule:** orchestration must never add steps the beginner has to understand; it happens behind the scenes.

- [ ] **Step 2: Acceptance check** — states subagents are the default and swarm/MCP are optional "level up", never required.
- [ ] **Step 3: Commit** `git add -A && git commit -m "docs: add orchestration reference"`

---

## Task 15: Templates

**Files:**
- Create: `skills/noob/templates/prd.md`
- Create: `skills/noob/templates/design-tokens.css`
- Create: `skills/noob/templates/security-checklist.md`
- Create: `skills/noob/templates/video-script.md`

- [ ] **Step 1: `prd.md`** — fill-in beginner product plan: App name, One big promise, What it does (3 bullets), Who it's for, The ONE core feature for v1, What we are NOT building yet, What it needs (database? auth? AI? — link feature-advisor), Success = (one sentence).

- [ ] **Step 2: `design-tokens.css`** — the exact premium palette from Task 7 as CSS variables, with `:root` (light) and `[data-theme="dark"]` (dark) blocks, plus `--cta`, `--bg`, `--surface`, `--text`, `--muted`, `--border`, `--accent`, `--success`. Use the hex values from Task 7.

```css
:root {
  --bg: #FAFAF7; --surface: #FFFFFF; --text: #16161A; --muted: #A1A1AA;
  --border: #E5E5E0; --accent: #FF2D78; --accent-2: #7C3AED;
  --cta: #FF2D78; --success: #10B981; --gold: #D4AF37;
}
[data-theme="dark"] {
  --bg: #0A0A0B; --surface: #16161A; --text: #FAFAF7; --muted: #A1A1AA;
  --border: #26262B; --accent: #FF2D78; --accent-2: #7C3AED;
  --cta: #FF2D78; --success: #10B981; --gold: #D4AF37;
}
```

- [ ] **Step 3: `security-checklist.md`** — the end-of-build pass as checkboxes: no secrets committed (`git log -p | grep`-style guidance in plain words), `.env` in `.gitignore`, no hardcoded keys, inputs validated, auth on sensitive routes, dependencies sane, permissions reviewed, keys that touched chat are rotated. Each item has a plain-English "why."

- [ ] **Step 4: `video-script.md`** — the marketing output format from Task 9 as a fill-in template (Video Goal → … → 3 Variations).

- [ ] **Step 5: Validate the CSS variables parse-check (no syntax error) and commit**

Run: `grep -c -- '--' skills/noob/templates/design-tokens.css` → ≥8
```bash
git add skills/noob/templates/
git commit -m "feat: add prd, design-tokens, security-checklist, video-script templates"
```

---

## Task 16: Example walkthrough

**Files:** Create: `skills/noob/examples/first-ai-app-walkthrough.md`

- [ ] **Step 1: Write one complete, realistic beginner transcript-style walkthrough:** a person with zero coding builds a tiny AI app (e.g. "a page where I paste my notes and get a quiz"). Show: the 2-question intake, the plain-English plan, the feature-advisor offering an LLM API key + the secure secrets flow, a permission pre-explain box in action, the premium design pass, the security pass + quality bar, and the deploy. Keep it true to how the skill behaves (don't promise features the skill doesn't have).

- [ ] **Step 2: Acceptance check** — the walkthrough shows the intake, a "You're about to say YES to:" box, the secrets flow, and both hard gates.
- [ ] **Step 3: Commit** `git add -A && git commit -m "docs: add first-ai-app walkthrough example"`

---

## Task 17: README (sell it + install + quickstart)

**Files:** Create: `README.md`

- [ ] **Step 1: Write README.** Required sections:
  - **Headline + promise:** "Build your first AI app — even if you've never written a line of code."
  - **What it is:** a Claude Code plugin that guides you one step at a time; premium design + security built in.
  - **Who it's for:** total beginners.
  - **Install (one block):** the current Claude Code plugin install commands (verify exact syntax against `claude` docs during build — e.g. add the marketplace/repo then `/plugin` install). Do NOT guess; confirm.
  - **Quickstart:** install → open Claude Code → type `/noob` → answer 2 questions → follow the steps.
  - **What it does** (the modules, in plain language).
  - **Safety note:** how it handles API keys + the permission explainer.
  - **No private data** — generic, reusable.
  - Badges/License (MIT).

- [ ] **Step 2: Acceptance check** — README has Install + Quickstart + `/noob` trigger and contains NO secrets/personal data. Run: `grep -ni -e 'sk-' -e 'api_key=' -e 'jacob' -e 'seankklol' README.md` → no real secrets/personal identifiers (a generic "by Jacob Hurvitz" credit line is fine; keys are not).
- [ ] **Step 3: Commit** `git add README.md && git commit -m "docs: add README with install and quickstart"`

---

## Task 18: Whole-plugin validation

**Files:** none (verification only)

- [ ] **Step 1: Validate manifest + structure**

Run:
```bash
python3 -c "import json;json.load(open('.claude-plugin/plugin.json'));print('manifest OK')"
test -f skills/noob/SKILL.md && echo "skill OK"
ls skills/noob/references/*.md | wc -l    # expect 11
bash -n hooks/explain-permission.sh && echo "hook syntax OK"
bash hooks/explain-permission.test.sh     # expect 4 PASS
```
Expected: `manifest OK`, `skill OK`, `11`, `hook syntax OK`, four `PASS`.

- [ ] **Step 2: Load test in Claude Code (manual).** Install the local plugin and confirm the `noob` skill appears and `/noob` triggers Noob Mode. Document the exact install command used in the README if it differed from the guess. (If `claude` CLI plugin install is available: add the local path as a marketplace/plugin and list skills.)

- [ ] **Step 3: Self-review against the quality bar.** Read `references/quality-bar.md` and confirm the repo itself passes (no placeholders, no secrets committed, every routed reference exists). Run: `for f in $(grep -o 'references/[a-z-]*\.md' skills/noob/SKILL.md|sort -u); do test -f "skills/noob/$f" || echo "MISSING $f"; done` → no output.

- [ ] **Step 4: Commit any fixes** `git add -A && git commit -m "chore: whole-plugin validation fixes"`

---

## Task 19: Publish to GitHub (requires Jacob's go-ahead)

**Files:** none (publishing)

> Do NOT run this task until Jacob confirms — it is the one outward-facing, hard-to-reverse step.

- [ ] **Step 1: Confirm with Jacob**, then create the public repo and push:

```bash
gh repo create Jumpsy/noob-skill --public --source=. --remote=origin --description "Build your first AI app even if you can't code — a Claude Code plugin." --push
```

- [ ] **Step 2: Verify** the repo is public, README renders, and a clean clone installs as a plugin.
- [ ] **Step 3:** (optional) Tag `v0.1.0`.

---

## Self-Review (completed)

- **Spec coverage:** §3 principles → Task 3/4; §4 architecture → Tasks 1,3; §5 entry UX → Task 3; §6 modules 1–6 → Tasks 5–6 (build/advisor), 7 (design), 11+12+15 (security/quality), 8+9+10 (marketing/psych/business), 13+2 (permission translator), 14 (orchestration); §7 hard gates → Task 3 + 11 + 12; §8 distribution → Tasks 1,17,19; §9 non-goals respected; §10 success criteria → Task 16 + 18. No gaps.
- **Placeholder scan:** structured files (manifest, hook, CSS) have complete content; prose files have concrete required-content lists + grep acceptance checks rather than vague "write good docs."
- **Consistency:** the 12 routing filenames in Task 3 match the File Structure table and Tasks 4–14 (11 reference files + SKILL.md routes to all 11; note: "12" in earlier prose = 11 references; SKILL.md count check in Task 3 Step 3 uses the actual list — reconcile to 11 reference files). Hook tool list in Task 2 matches the manifest matcher in Task 2 Step 5.
- **Research dependency:** Task 6 (feature-advisor) and Task 17 (install command) explicitly require verifying current facts — flagged, not guessed.
