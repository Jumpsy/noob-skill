# Video — decide if it's needed, then build it with Remotion

Some businesses are lifted by a short video (promo, launch, product walkthrough); some don't need
one. **Decide first, then build only if it helps.** Videos are made with **Remotion** (you write
the video as React code, then render an MP4 — no editing software).

## Step 1: does this business need a video?
**Lean yes if:** it's a brand-new startup launch, a product/app that benefits from a walkthrough,
a visually-driven business (restaurant, gym, salon, travel, fashion), they want social/ad content
(Reels/TikTok/Shorts), or they have real footage/photos to feature.
**Lean no if:** a simple local-service site that just needs to look credible and convert (plumber,
accountant) and they have no footage — a clean page + real photos is enough. Don't force a video.
Say your recommendation plainly and let the user decide.

## Step 2: install Remotion (pre-explain the permission first)
- New video project: `npm create video@latest` (pick a template).
- Or add to an existing project, then preview in the studio: `npx remotion studio`.
- Render the final MP4: `npx remotion render`.
Explain each in plain words and use the permission box (`permission-translator.md`) before running.
If the `remotion` / `remotion-best-practices` skills are installed, use them (`specialist-tools.md`).

## Step 3: build a good video (not a vibe-coded one)
- **Script it first** with `marketing-hooks.md` (hook in 1s → retention → payoff → CTA).
- **Use real assets** from `business-assets.md` (their photos/logo/footage); fill gaps with
  `images.md` art. Brand-new startup → generate the visuals.
- **Brand it:** their colors/fonts (`design-luxury-color.md`), real copy (humanized).
- **Tasteful motion:** easing, short transitions, readable text with safe margins — **no infinite
  spinners**, no AI-slop motion. Captions on. Licensed/owned/free assets only.
- **Cut for platform:** 9:16 (TikTok/Reels/Shorts) by default; also 1:1 / 16:9 if needed.

## Step 4: deliver
Render the MP4(s), show the user where the file is, and how to post it. Keep the Remotion project
in their repo so they can tweak text/photos and re-render later.

## Rules
- Beginner-simple: never make them learn Remotion internals — you write/render it, they review.
- Only ship a video if it genuinely helps (Step 1). Quality bar still applies (`quality-bar.md`).
