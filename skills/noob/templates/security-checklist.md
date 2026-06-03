# Security checklist — run before shipping

Tick every box. Each has a plain-English "why."

- [ ] **No secrets in the code** — keys live only in `.env`. *Why: code can end up public.*
- [ ] **`.env` is in `.gitignore`** — and no `.env` in any commit. *Why: stops keys leaking to GitHub.*
- [ ] **No key-shaped strings committed** — scan project + history (e.g. `sk-`, `api_key=`, long
      random tokens). *Why: leaked keys cost money / get abused.*
- [ ] **Keys that touched the chat were rotated** — regenerated in the provider dashboard.
      *Why: chat history isn't a safe place for a live key.*
- [ ] **User input is validated** — nothing dangerous runs from what a user types. *Why: stops attacks.*
- [ ] **Sensitive things sit behind login** — private data/accounts require auth. *Why: keeps users' data private.*
- [ ] **Dependencies look sane** — no random unknown packages. *Why: supply-chain safety.*
- [ ] **Permissions reviewed** — the app only asks for what it needs. *Why: least privilege.*
- [ ] **(If installed) ran the `security-review` skill** — deeper automated pass.

**Then write the user a plain-English Security Report:** what you checked, what's safe, what they
must still do.
