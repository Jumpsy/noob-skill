# Images — Claude generates them (free, no API key)

A beginner has **only Claude** — no paid image AI, no keys. You still make real images, two ways:

> **Real first:** if this is a real business, use the owner's OWN photos/logo before generating
> anything (`business-assets.md`). Generate only to fill gaps.

## A) Claude-authored SVG / CSS / canvas art — always available, instant, no network
Write the image directly as code. Best for **logos, icons, illustrations, hero graphics,
backgrounds, patterns, gradients, charts, badges, empty-states, favicons, og images**. Crisp at
any size, themeable to `design-tokens.css`, zero dependencies. **This is the default for UI/brand art.**

## B) Free open-source image generator — for photoreal / rich raster images (no key)
For photos and complex illustrated art, connect to a **free, keyless, open-source generator**
(FLUX/SD-backed). The current best is **Pollinations.ai** — free, no signup, no API key.

**Use it like this (verify first, then save into the project):**
1. **Verify it's reachable and still keyless** before relying on it — do a tiny test fetch. If it
   now requires a key, is down, or errors → **fall back** (see below). Never block the build on it.
2. Generate + **save the file into the project** (don't hotlink a finished site to a third party):
   ```bash
   # URL-encode the prompt. Saves a real image into the project.
   curl -fL "https://image.pollinations.ai/prompt/<url-encoded-prompt>?width=1200&height=630&model=flux&seed=1&nologo=true" -o public/hero.png
   ```
   (If that host/params change, check the current Pollinations API and adjust. Some endpoints
   moved to `gen.pollinations.ai/image/{prompt}` — use whatever is currently keyless.)
3. Optimize to **WebP**, size right, add **alt text**, lazy-load.

**Fallback chain if the free generator needs a key or fails:**
SVG/CSS art (A) → free keyless stock (Lorem Picsum) or the user's own uploads → only then, an
image-API + key if the user happens to have one (`secrets-and-security.md`). Always end with real
visuals, never gray boxes.

## Safety + honesty
- A generator is a **third-party service**: it receives the prompt text. Don't put anything
  private in prompts. **Pre-explain the fetch** like any permission (`permission-translator.md`):
  "this sends your image description to a free service and saves the picture into your project."
- Free services can change or rate-limit — that's why we verify + fall back, and save files
  locally so the finished site doesn't depend on the service staying up.
- A ready-made install card for this lives at `recipes/add-free-ai-images.md`.

## Rules
- **No gray placeholder boxes** in a finished site.
- Match the design direction (`design-luxury-color.md`) — intentional, not stock-y slop.
- **Icons, not emojis** in the product (`toolbox.md`).
