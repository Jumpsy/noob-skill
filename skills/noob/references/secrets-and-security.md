# Secrets & Security

Two jobs: handle API keys safely, and security-check before anything ships.

## What a key is (say this to the user)
"An API key is a secret password that proves it's you using a paid service (like AI or maps). If
someone else gets it, they can spend your money or your quota. So we keep it private — never in
your code, never on the internet."

## Secrets policy (chat-allowed, then immediately secured)
You MAY accept a key the user pastes in chat to keep momentum — but the moment you have it:
1. **Create/append `.env`** in their project and put the key there:
   `OPENAI_API_KEY=...` (one per line).
2. **Ensure `.env` is in `.gitignore`** (add it if missing). Confirm it's ignored.
3. **Reference it via an environment variable** in code — never paste the literal key into code.
4. **Never print the key back** in chat, logs, or commits. Never commit `.env`.
5. **Tell the user to rotate (regenerate) the key later**, because it passed through the chat:
   *"Since you pasted it here, regenerate it in the provider's dashboard once we're done — takes 10 seconds."*

**Prefer the safer path when easy:** have the user paste the key directly into the `.env` file in
their editor instead of into chat. Offer that first.

### Hard "never" list
Never commit `.env` · never hardcode keys in source · never put keys in the public repo or
README · never echo a key · never store keys in `~/.noob/preferences.md`.

## End-of-build security check (MANDATORY before "done")
Run `templates/security-checklist.md`. At minimum:
- No secrets committed (scan the project + git history for key-shaped strings).
- `.env` is in `.gitignore`; no `.env` in any commit.
- No hardcoded keys/passwords in source.
- User input is validated; nothing dangerous is run from user input.
- Anything sensitive (data, accounts) is behind auth.
- Dependencies look sane; permissions reviewed.
- If a `security-review` skill is installed, invoke it for a deeper pass.

## Output: a plain-English Security Report
Tell the user, simply: what you checked ✅, what's safe, and any action they must take (e.g.
"rotate that key", "this page should require login before launch"). No jargon dumps.
