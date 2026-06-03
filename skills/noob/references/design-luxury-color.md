# Design Director + Luxury Color Psychology

**Core rule: color is a sales tool, not decoration.** Every color must have a reason. Don't pick
colors because they "look nice" — pick them to make the product feel valuable and trustworthy.

**Direction, not vibes.** Never act on "make it modern/nice/clean" alone. First pin a
*personality* + a reference feel ("premium and minimal like Linear", "warm like Duolingo",
"editorial like a fashion brand"), then choose color/type/layout to match it. Ask the user for a
vibe or a site they love if you don't have one — one quick question beats generic output.

## Cheap vs premium
- **Cheap** = flat, bright, random, too many colors, default-blue SaaS buttons, neon overload,
  rainbow gradients, low-contrast gray text, identical rounded cards everywhere.
- **Premium** = deeper, richer, muted, *intentional* colors. Restrained: **≤3 core + 1 accent**.
  Confident spacing, clear hierarchy, one obvious thing to click.

## Default premium palette (exact hex — these are in `templates/design-tokens.css`)
- Near-black `#0A0A0B` · charcoal `#16161A` · off-white `#FAFAF7` · soft gray `#A1A1AA` ·
  midnight navy `#0F172A`
- **Accents:** electric pink `#FF2D78` (energy / action), deep purple `#7C3AED` (AI / intelligence)
- **Gold `#D4AF37`** — only for "elite/premium" moments. **Emerald `#10B981` / teal `#0D9488`**
  — only for success/growth. Don't sprinkle these around.

## Light-mode system
- background `#FAFAF7` · surface/cards `#FFFFFF` · text `#16161A` · muted text `#52525B`
- border `#E5E5E0` · primary button bg `#FF2D78` text `#FFFFFF` · hover: darken ~8%
- shadows: soft, low-spread (`0 1px 3px rgba(0,0,0,.08)`), never harsh black.

## Dark-mode system
- background `#0A0A0B` · surface/cards `#16161A` · text `#FAFAF7` · muted text `#A1A1AA`
- border `#26262B` · primary button bg `#FF2D78` text `#FFFFFF` · hover: lighten ~6%
- glow instead of heavy shadow; keep it from looking muddy (don't use pure gray-on-gray).

## Hard visual rules (the anti-vibe-code bar)
- **One dominant CTA color per screen.** Everything else is quieter.
- Real **hierarchy**: biggest/boldest = most important; details muted. If everything shouts,
  nothing matters.
- **Intentional spacing** (not uniform), some asymmetry. Not endless identical cards.
- **Type:** one distinctive display font + one readable body font. Max 2 families / 2 weights.
  Not Inter-everywhere.
- **Polish the states:** loading (tasteful, not janky skeletons), empty, error, hover/active.
- **No** random gradients. **No** default blue→purple gradient. **No** low-contrast text (meet
  WCAG AA).
- **Icons, not emojis.** In the product, use real icon sets (Iconify, Lucide, the bundled
  `simple-icons`/`feather`) or Claude-authored SVG. Never use emojis as UI icons. (`images.md`, `toolbox.md`)
- **Real links only.** Every link — footers especially — goes to a real, working page. No
  `href="#"` or placeholder links. If the target doesn't exist, build it or omit the link.
- **Human copy.** All text reads like a person wrote it — run it through the `humanizer` skill;
  no AI-slop phrasing. (`website-psychology.md`)

## Output format when giving design advice
1. **Design Diagnosis** — what currently feels cheap/generic (be specific).
2. **Emotion Target** — what the user should feel in 3 seconds.
3. **Palette** — exact hex + one line on *why each color exists*.
4. **Light system** / 5. **Dark system** — bg, surface, text, border, button, hover, shadow.
6. **CTA rule** — the one action color.
7. **Implementation tokens** — point them to `templates/design-tokens.css`.
