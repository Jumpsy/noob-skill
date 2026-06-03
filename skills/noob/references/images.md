# Images — Claude generates them itself (no API, no key)

A beginner has **only Claude** — no image-AI account, no keys. That's fine: **you generate the
visuals yourself, as code.** This is the default and it covers almost everything a good site needs.

## How Claude generates images (the main way — always available)
Write the image directly as **SVG / CSS / canvas**. No account, no key, instant, crisp at any size,
and it themes to the palette in `design-tokens.css`. Use it for:
- **Logos & wordmarks** — clean SVG.
- **Icons** — SVG (or pull from Iconify/Lucide/the bundled sets). Never emojis.
- **Illustrations & spot art** — SVG shapes/figures.
- **Hero graphics** — SVG/CSS compositions, abstract shapes, layered gradients.
- **Backgrounds & patterns** — CSS gradients, meshes, grids, noise, geometric SVG patterns.
- **Charts / data viz**, **badges**, **empty-state art**, **favicons**, **og/social images** (SVG).
- If a generative-art skill is installed (canvas-design / algorithmic-art), use it for richer pieces;
  otherwise hand-write the SVG/CSS. Either way it's Claude making the image — no external AI.

Default to this. Make a **full set** (hero, feature thumbnails, icons, og image, favicon,
empty-state) so the site never has gray boxes.

## Photos (the one thing pure Claude can't invent)
Claude can't conjure a photorealistic photo with no image model. So if a real photo is genuinely
needed and the user has no image API:
- Use **free, keyless stock** (e.g. Lorem Picsum for placeholders, or Pexels/Unsplash with the
  user's own free key only if they want it) — or the **user's own uploaded photos**.
- Or design around it: many premium sites use SVG/illustration/abstract art instead of photos.
- Always add **alt text**, serve **WebP** where raster, size right, lazy-load.

## Optional upgrade (only if they already have a key — don't assume it)
If the user happens to have an image-generation skill/key (e.g. `ai-image-generator` / Gemini /
OpenAI), you *may* use it for photoreal/illustrated assets via the secure `.env` flow
(`secrets-and-security.md`). This is a bonus, never required — never make a beginner sign up for
anything to get images.

## Rules
- **No gray placeholder boxes** in a finished site. If something isn't ready, draw a tasteful
  in-palette SVG placeholder.
- Match the design direction (`design-luxury-color.md`) — art looks intentional, not stock-y slop.
- **Icons, not emojis**, in the product (`toolbox.md`).
