# Images — Claude makes the visuals

A site/app needs real visuals, not gray boxes. You generate images **two ways** — prefer the
first when it fits, because it's free, crisp, and on-brand.

## 1) Claude-authored vector / code art (no API key) — prefer this
You can write images directly as code. Use this for logos, icons, patterns, backgrounds, simple
illustrations, charts, badges, hero shapes:
- **SVG** — crisp at any size, tiny, themeable with your palette (`design-tokens.css`).
- **CSS / canvas** gradients, meshes, geometric patterns, decorative backgrounds.
- If a design-art skill is installed (e.g. canvas-design / algorithmic-art), use it for richer
  generative pieces. Otherwise hand-write the SVG/CSS.
This is genuinely "Claude generating the image" — no account, no key, instant.

## 2) Photoreal / rich illustrated images (needs an image API) — for photos & complex art
For product photos, lifestyle shots, detailed illustrations:
- Use an **image-generation skill/API** — e.g. the `ai-image-generator` skill (Gemini / OpenAI
  image models). Needs an API key → set it up via `secrets-and-security.md`.
- **Stock alternative:** Unsplash (free key) for real photography.
- Tell the user plainly which one needs a key, and why.

## Always
- **Generate a real set**, not one: hero, feature thumbnails, og/social image, favicon, empty-state art.
- **Optimize:** export/serve **WebP**, size them right, lazy-load. (Quality bar: perf.)
- **Alt text** on every image (accessibility + SEO).
- **No placeholder gray boxes** in a "finished" site. If an image isn't ready, generate at least
  a tasteful SVG placeholder in-palette — never `<img src="">` or a broken link.
- Match the design direction (`design-luxury-color.md`): art should feel intentional, not stock-y slop.

## Icons (not emojis)
Icons in the UI come from real icon sets (Iconify, Lucide, the bundled `simple-icons`/`feather`),
or Claude-authored SVG — **never emojis** in the product. See `toolbox.md`.
