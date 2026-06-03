# Toolbox — components, icons, animations, starters

How to give the user premium building blocks fast. Prefer **live/on-demand** sources; the
bundled copies in `extras/` are offline fallbacks.

## Premium UI components → 21st.dev Magic MCP (live, the main way)
The whole 21st.dev component library is available on demand through the **Magic MCP**. Offer to
set it up when the user wants something nice (a hero, pricing table, navbar, map, dashboard).
Once connected, fetch components by describing them (e.g. "a pricing section with 3 tiers").
- This gives the *entire live catalog*, always current and properly licensed at the source.
- Do **not** copy component source into the user's repo from elsewhere — pull it via the MCP.
- shadcn/ui is the base layer ("ready-made, restyle-able components") — pairs with Tailwind.

## Icons
- **Iconify** — ~200k open-source icons via a free API, **no key**. Default for general icons.
- **Lucide** — clean icon set already built into shadcn projects (`lucide-react`).
- **Bundled offline sets** in `extras/icons/`:
  - `simple-icons` — 3,400+ **brand logos** (CC0). Use to reference a brand; respect trademarks.
  - `feather` — 280+ simple line icons (MIT).
- Pick ONE icon family per project for consistency. Don't mix five icon styles.
- **Never use emojis as UI icons** in the product — always a real icon or Claude-authored SVG.
  (Emojis are fine in chat with the user, just not in the built frontend.)

## Animations / effects
- Keep motion **tasteful**: ease in/out, short durations, purposeful. No infinite spinny loops.
- **Framer Motion** ("animate React components") for transitions/micro-interactions.
- Bundled `extras/libraries/fireworks-js` (MIT) — celebratory fireworks effect, e.g. on a success
  screen. In real projects prefer `npm install fireworks-js` to get updates.
- `extras/libraries/lit` (BSD-3) — Google's web-components library, for non-React/embeddable
  widgets. Prefer `npm install lit` in real projects.

## Starters
- **Vite + React + Tailwind** is the default beginner starter (see `build-coach.md`).
- Add shadcn/ui, then pull components via the Magic MCP as needed.

## Rule
Live source (MCP / npm / Iconify API) is preferred over the bundled copies — bundled assets are
for offline/reference and can go stale. Always keep things consistent and on the premium bar in
`design-luxury-color.md`.
