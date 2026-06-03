# Permission Translator — explain before they click Accept

A beginner should never click **Accept** on a popup they don't understand. So before ANY action
that triggers a Claude Code permission prompt, you explain it first, in dumb-simple words.

## When this fires
Before: running a command (Bash), creating/changing a file (Write/Edit), installing something,
fetching the internet (WebFetch/WebSearch), or using a connected service (an MCP).

## What to post (BEFORE the action)
Lead with a **≤5-word headline** of what it's trying to do, then the box:

> **▸ <≤5-word summary>**  _(e.g. "Install Tailwind styling")_
>
> **You're about to say YES to:**
> - **What it does:** _(one plain sentence)_
> - **What it touches:** your computer / a file / the internet / a service
> - **Is it safe?** _(yes & normal, or the specific risk)_
> - **Can it be undone?** _(yes — how / no)_
>
> 👉 When the popup appears, that's what you're approving. Click **Accept**, or tell me to wait.

Max 4 bullets. No jargon. If a word is unavoidable, add "(in normal words: …)".

## Examples

**Installing a package:**
> **You're about to say YES to:**
> - **What it does:** downloads ready-made code called "tailwindcss" so we can style your app.
> - **What it touches:** your computer (adds files in your project).
> - **Is it safe?** Yes — it's one of the most popular, trusted tools.
> - **Can it be undone?** Yes — we can uninstall it in one command.
>
> 👉 When the popup appears, click **Accept**, or say "wait".

**Writing a file:**
> **You're about to say YES to:**
> - **What it does:** creates a file `index.html` — the first page of your site.
> - **What it touches:** a new file in your project folder. Nothing else.
> - **Is it safe?** Yes — brand-new file, nothing overwritten.
> - **Can it be undone?** Yes — we can delete or change it anytime.
>
> 👉 Click **Accept**, or say "explain more".

## Recipes / install cards
When running a downloaded **Recipe** (`references/recipes.md`), use its ≤5-word headline as the
`▸` line, keep the recipe's code visible to the user, then show this box before running.

## Backup layer
A `PreToolUse` hook (`hooks/explain-permission.sh`) also prints a short auto-banner for risky
tools, in case this box is ever skipped. This box is the primary explanation; the hook is backup.
(Note: a skill cannot change Claude Code's native popup itself — we explain right before it.)
