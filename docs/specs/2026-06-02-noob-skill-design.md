# Noob Skill — Design Spec

**Date:** 2026-06-02
**Owner:** Jacob Hurvitz
**Status:** Approved (brainstorming) → ready for implementation plan
**Repo:** `noob-skill` (GitHub org to confirm: default `Jumpsy`, public)

---

## 1. One-line summary

A one-install Claude Code plugin that turns Claude into a patient, premium AI-app
builder for people who have **never written code** — so anyone can build and ship their
first real AI app the way they'd use Lovable, but inside Claude Code.

## 2. Who it's for

- People who do not know how to code and do not know what "vibe coding" means.
- They want to build decent sites / small AI apps for themselves or for other people.
- They are intimidated by jargon, permission prompts, API keys, and "where do I even start."

The skill's job is to remove every one of those fears and walk them to a shipped,
secure, premium-looking app.

## 3. Design principles (non-negotiable)

1. **Plain English always.** No jargon without a one-line, dumb-simple explanation.
2. **One step at a time.** Every reply ends with the single next thing to click or type.
3. **Never assume prior knowledge.** Treat the user as a smart person who has simply
   never done this before — never as stupid, never as an engineer.
4. **Premium by default.** Reject "vibe-coded" output. Every app must look intentional.
5. **Safe by default.** Secrets are handled correctly; nothing risky ships without a check.
6. **Honest.** Never claim something is done, secure, or working without verifying it.
7. **Works for anyone.** Functions with *only* Claude Code installed; automatically uses
   more power (MCPs, multi-agent swarm) when it detects it, but never requires it.

## 4. Architecture — "one lean router skill + on-demand reference files" (Approach A)

A single skill (`noob`) acts as the router/brain. Its `SKILL.md` is intentionally lean:
it flips Claude into "Noob Mode," figures out what the user is trying to do, routes to the
right reference file(s), and enforces the hard gates. The deep intelligence lives in
separate reference files that Claude reads **only when that moment arrives** (progressive
disclosure), so context stays small and fast no matter how much knowledge the repo holds.

The repo is packaged as an installable plugin so a beginner can add it in one line.

### Repo tree

```
noob-skill/
  README.md                      # sell it + one-line install + "your first app in 10 min"
  LICENSE                        # MIT
  .claude-plugin/plugin.json     # makes it installable as a Claude Code plugin
  hooks/explain-permission.sh    # PreToolUse beginner banner (auto-banner safety layer)
  docs/specs/                    # this spec + future specs
  skills/noob/
    SKILL.md                     # router/brain: Noob Mode, intake, routing, gates
    references/
      noob-mode.md               # how to talk to a beginner (tone, pacing, "next click" rule)
      build-coach.md             # idea -> working app: decision tree, no jargon
      feature-advisor.md         # what Claude Code + ecosystem can do; "if you want X you need Y"
      design-luxury-color.md     # color-as-sales-tool, premium light/dark systems, tokens
      website-psychology.md      # what to put on a page + why (3-sec test, pain->solution->result)
      marketing-hooks.md         # viral hooks + short-form video scripts
      business-strategy.md       # positioning, pricing, differentiation
      secrets-and-security.md    # API-key flow (chat-then-secured) + end-of-build security check
      quality-bar.md             # "is it actually done / not vibe-coded" checklist
      permission-translator.md   # the 4-bullet "what you're saying YES to" rules
      orchestration.md           # subagents by default; auto-use swarm/MCPs if present
    templates/
      prd.md                     # fill-in product plan
      design-tokens.css          # premium CSS variables starter
      security-checklist.md      # end-of-build security pass
      video-script.md            # marketing video script format
    examples/
      first-ai-app-walkthrough.md# one complete beginner walkthrough, start to ship
```

## 5. Entry-point UX

- **Triggers:** `/noob`, plus natural phrases — "help me build my first app", "I can't code",
  "I want to make a website/app", "I don't know how to vibe code".
- **Intake (max 2 questions):** *What do you want to make?* and *Who is it for?*
- After intake, Claude drives the build via Build Coach, pulling in design, security,
  marketing, and the feature advisor as each becomes relevant.

## 6. Capability modules (the intelligence)

Each module is a reference file the router loads when relevant. They are "modes," but the
user never has to name them — Claude switches based on what's happening.

1. **Build Coach + Feature/MCP/API Advisor** *(core)*
   - Walks idea → working app in plain language.
   - Proactively detects needs and offers to set them up:
     - "remember users / save data" → **database** (e.g. Supabase, Convex)
     - "let people log in" → **auth**
     - "put it online so others can use it" → **hosting/deploy** (e.g. Vercel)
     - "connect Gmail / Stripe / Slack / Drive / etc." → **an MCP server** (+ how to add it)
     - "AI inside the app" → **an LLM API key** (+ the secure secrets flow)
     - "generate images" → **an image API**
   - The actual feature/MCP/API catalog is **researched during implementation** so it is
     accurate and current, not guessed.

2. **Design Director + Luxury Color Psychology** *(core)*
   - Color is a sales tool, not decoration. Cheap = flat/bright/random/too-many. Premium =
     deeper, richer, muted, intentional, restrained.
   - Default premium direction: near-black, charcoal, off-white, soft gray, midnight navy;
     accents electric pink + deep purple; gold only for "elite" moments; emerald/teal for success.
   - Outputs light-mode + dark-mode systems, button/CTA states, gradient/shadow/glass rules,
     typography pairing, and exact hex + tokens.
   - Enforces the anti-vibe-code visual bar (one dominant CTA, real hierarchy, polished
     loaders/empty/error states, no default-blue SaaS look, no random gradients).

3. **Security + Quality Gate** *(core)*
   - **Secrets policy:** Claude may accept a key in chat to keep momentum, but must
     **immediately** move it to `.env`, add `.env` to `.gitignore`, never commit it, and tell
     the user to rotate it later. Prefers the guided `.env` path when easy.
   - **Mandatory end-of-build security check** before declaring done (OWASP-style review;
     may invoke an installed `security-review` skill if present).
   - **Quality bar:** app actually works + looks premium + nothing risky committed.

4. **Marketing + Website Psychology + Business** *(add-on, included in v1)*
   - Website psychology: 3-second test, pain→solution→result, specificity over vague claims,
     trust signals, objection handling, one big promise, reduce cognitive load.
   - Marketing hooks + short-form video scripts (hook → retention → payoff; 10 hook options;
     full spoken + visual script; platform-specific).
   - Business: positioning, pricing, differentiation ("not just another ChatGPT wrapper").

5. **Plain-English Permission Translator** *(core, NEW)*
   - **Pre-explain (model layer):** before any action that will trigger a Claude Code
     permission prompt, Claude posts a **"You're about to say YES to:"** box with **max 4
     dead-simple bullets**: (a) what it does, (b) where/what it touches, (c) is it safe,
     (d) can it be undone. So the user understands the popup before clicking Accept.
   - **Auto-banner (hook layer):** the plugin ships a `PreToolUse` hook
     (`hooks/explain-permission.sh`) that prints a beginner banner for risky tools
     automatically, even if the model forgets — mapping tool → dumb words
     (e.g. "⚠️ runs a command on YOUR computer", "creates or changes a file",
     "installs something from the internet").
   - Note recorded in spec: a skill/hook **cannot** rewrite Claude Code's native permission
     dialog itself; this design delivers the same understanding by explaining immediately
     before the dialog appears.

6. **Orchestration** *(core, invisible to user)*
   - Default: use Claude Code subagents (everyone has these) to parallelize work.
   - If it detects MCPs or Jacob's local multi-agent swarm, it uses them — but never requires them.

## 7. Hard gates (Claude may NOT say "done" until both pass)

1. **Security pass** — secrets correctly handled, `.env` gitignored, no secrets in commits,
   end-of-build security review completed.
2. **Quality bar** — app runs, looks premium (passes design checklist), no broken states.

Plus the always-on **permission pre-explainer** before any permission-triggering action.

## 8. Distribution

- Public GitHub repo, MIT licensed.
- Installable as a Claude Code plugin via `.claude-plugin/plugin.json`.
- README leads with the promise, a 60-second install, and a "build your first app" quickstart.
- README must NOT contain any of Jacob's private data, keys, customer info, or unlaunched ideas
  (the repo teaches frameworks, it does not expose his life).

## 9. Explicit non-goals (v1)

- Not shipping Jacob's actual 4-agent tmux swarm (too much setup for a non-coder).
- Not a prompt pack — it is a structured, progressive-disclosure skill.
- Not rewriting Claude Code's native permission UI (impossible from a skill; we pre-explain instead).
- No private/secret business content in the public repo.

## 10. Success criteria

- A person who has never coded can install it and ship a small, secure, premium-looking AI
  app by following Claude's one-step-at-a-time guidance.
- Every permission prompt is preceded by a 4-bullet plain-English explanation.
- No app is declared "done" without passing the security pass and quality bar.
- The skill works with only Claude Code, and transparently uses MCPs/swarm if available.

## 11. Open item to confirm with Jacob

- GitHub account/org + public/private (assumed `Jumpsy`, public).
