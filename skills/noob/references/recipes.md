# Noob Recipes — safe, downloadable "install cards"

A **Recipe** is a small file someone can download and drop on top of Noob Skill. It tells Claude
to install or set up *one* thing (a package, a component, an MCP, a starter, a config). Recipes
make sharing setups safe and transparent for beginners.

## What makes a recipe safe (the rules you enforce)
When the user points you at a recipe file (or pastes one), you MUST:
1. **Read its ≤5-word summary** at the very top and show it to the user, big and first:
   `Recipe: <≤5 words>` — e.g. `Recipe: Add Stripe payments`.
2. **Keep the code visible.** Never hide what it will run. Show the exact commands/code from the
   recipe so the user can see it.
3. **Translate before running.** Before executing anything, run the permission explainer
   (`permission-translator.md`) — lead with the same ≤5-word headline, then the 4 plain bullets.
4. **Get an explicit OK**, then run it step by step (pre-explaining each permission as usual).
5. **Security still applies.** Any keys → the `.env` flow (`secrets-and-security.md`). Run the
   quality/security checks after (`quality-bar.md`). If a recipe looks risky (deletes files,
   curls a script into a shell, asks for broad access), say so plainly and let the user decide.

## Recipe file format (see `templates/recipe.md`)
A markdown file. The FIRST line is the ≤5-word summary as an H1. Then a plain "What it does",
the **visible code**, and optional "Why / Notes".

```markdown
# Add Stripe payments            ← ≤5-word summary, always first

## What it does (plain words)
Lets your app take card payments.

## Code (this is exactly what will run — nothing hidden)
​```bash
npm install stripe
​```
…plus the setup steps…

## Needs
A Stripe secret key → we'll store it safely in .env.
```

## How you present a recipe to the user
> **Recipe: Add Stripe payments** (≤5 words)
> Here's exactly what it will do — you can read every line:
> _<show the visible code>_
>
> **You're about to say YES to:**
> - **What it does:** installs Stripe so your app can take card payments.
> - **What it touches:** your project files (+ one secret key, kept safe).
> - **Is it safe?** Yes — Stripe is a trusted, standard tool.
> - **Can it be undone?** Yes — we can uninstall it.
>
> 👉 Want me to run it? Say "go", or "explain more".

## Rules of thumb
- One recipe = one job. If it tries to do ten things, split it or be extra clear.
- Recipes never bypass the permission explainer or the security checks — they ride on top of them.
- If a downloaded recipe has no ≤5-word summary, ADD one yourself from reading the code before
  showing it, so the user always gets the plain headline.
