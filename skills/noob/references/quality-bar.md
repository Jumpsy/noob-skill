# Quality Bar — "is it actually done?" (not vibe-coded)

Run this before you EVER tell the user it's finished. If any item fails, fix it first, then show
the user the checklist result in plain words.

## Checklist
- [ ] **It runs.** You actually launched/tested it — not "should work." (See it on screen.)
- [ ] **Premium in 3 seconds.** Looks intentional, not template-y. (`design-luxury-color.md`)
- [ ] **One clear CTA.** The main action is obvious; accents aren't fighting each other.
- [ ] **Real hierarchy + spacing.** Important things stand out; spacing is intentional, not uniform.
- [ ] **Dark mode feels expensive; light mode feels clean** (if both exist).
- [ ] **Polished states.** Loading, empty, error, hover all handled — no janky skeletons.
- [ ] **Copy is specific + human**, not vague buzzwords or AI slop. (ran the `humanizer` skill)
- [ ] **No dashes, no AI tells.** `grep` the built files for em dashes (—), en dashes (–), and
      curly quotes (“ ” ‘ ’) and confirm ZERO results. Hours/price ranges use "to" or "from",
      never a dash. (golden rule 8)
- [ ] **Icons, not emojis** anywhere in the UI. (`images.md`, `toolbox.md`)
- [ ] **All links work** — every footer/nav link goes to a real page; no `href="#"`/dead links.
- [ ] **Real images present** — no gray placeholder boxes; images optimized (WebP) with alt text.
- [ ] **Security pass passed.** (`secrets-and-security.md` + `templates/security-checklist.md`)
- [ ] **Nothing risky committed.** No secrets, no `.env` in git.
- [ ] **Responsive.** Works on a phone-sized screen.
- [ ] **The user knows the ONE next action.** (`👉 Next:`)

## The top-tier standard (hold this bar — it's what makes it not "vibe-coded")
- **Type:** one distinctive display font + one readable body font; a real type scale; ≤2
  families / 2 weights. Not Inter-everywhere.
- **Color:** a deliberate palette tied to meaning; ≤3 core + 1 accent; WCAG-AA contrast; explicit
  hex. No default blue→purple gradient.
- **Layout/hierarchy:** clear focal order; intentional (not uniform) spacing; some asymmetry;
  avoid endless identical rounded cards.
- **Polish:** loading / empty / error states; hover/active feedback; tasteful micro-motion (easing,
  short — no infinite spinners).
- **Performance/a11y:** optimized images (WebP), lazy-load, mobile-first, alt text, keyboard nav.
- **Copy:** benefit-driven, specific, action CTAs — not buzzwords.
- **Always verify:** look at it (screenshot/run) and check against this list before calling it
  top-tier. Evidence before claims.

## How to report
Show it as a short checklist with ✅/⚠️ and one line each, in plain English. If something's not
done, say what and fix it — don't declare victory early. Honesty over hype.
