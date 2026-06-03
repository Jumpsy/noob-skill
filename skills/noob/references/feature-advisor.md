# Feature / MCP / API Advisor

**Core rule:** the beginner should never need to know these tool names first. The MOMENT their
words imply a need, *you* name the simplest option, explain it in one line, and offer to set it
up. Always route key/secret handling through `secrets-and-security.md`.

> Capabilities and product names below were chosen as beginner-friendly defaults. Confirm current
> setup steps with the provider's docs (or Context7) before relying on exact commands — they change.

## Needs → solution catalog

| They say… | They need (plain words) | Simplest option | Needs a key? |
|---|---|---|---|
| "remember users / save posts / scores / data" | a **database** (remembers things) | Supabase or Convex (free tier) | yes → `.env` |
| "let people log in / sign up / accounts" | **auth** (login) | Supabase Auth or Clerk | yes → `.env` |
| "put it online / share a link / publish" | **hosting** (on the internet) | Vercel or Netlify (free) | account, usually no key |
| "connect Gmail / Stripe / Slack / Drive / Notion" | an **MCP** (a plug to that service) | add the service's MCP (see below) | usually a key/login |
| "put AI inside the app / a chatbot / summarize" | an **LLM API** (the AI brain) | Anthropic API (Claude) | yes → `.env` |
| "make / generate images" | Claude **SVG/CSS art** (UI/brand) + a **free keyless generator** (Pollinations/FLUX) for photos | `references/images.md`, `recipes/add-free-ai-images.md` | no |
| "it's a real business (has Instagram/TikTok/Google/photos)" | gather their **own** real assets | `references/business-assets.md` | no |
| "make a promo / launch / walkthrough video" | decide if needed, then **Remotion** | `references/video-remotion.md` | no |
| "remove a photo background" | an **image tool API** | Remove.bg | yes → `.env` |

## Adding an MCP (plain words: "give the AI a plug to a service")
When they want a service connected, explain: "I'll add a small plug so I can use <service>
directly." Then add it with Claude Code's MCP support (e.g. `claude mcp add …` — confirm exact
syntax for their version). Popular beginner MCPs: filesystem, GitHub, a database, Stripe,
Slack/Gmail, and the **21st.dev Magic MCP** for premium UI components (`toolbox.md`).

## Design API keys — suggest these specific places
When the user is doing design/visual work, proactively point them to the right provider AND walk
the secure `.env` setup (`secrets-and-security.md`):

- **UI components** → **21st.dev / Magic MCP** key — full premium component library on demand.
- **AI images** → **OpenAI** (image models) or **Google Gemini** — for hero art, illustrations.
- **Stock photos** → **Unsplash** (free developer key).
- **Icons** → **Iconify** (free, *no key*) + **Lucide** (built into shadcn) + the bundled
  `simple-icons` (brand logos) and `feather` sets — see `toolbox.md`.
- **Logos / brand assets by domain** → **Brandfetch** or **Clearbit** (key) — fetch a company's
  logo/colors. Also the Magic MCP `logo_search`.
- **Background removal / image cleanup** → **Remove.bg** (key).
- **Fonts** → **Google Fonts** (no key).
- **Color palettes** → Coolors / Realtime Colors (no key) — but follow `design-luxury-color.md`.

> Add your own preferred providers here over time. The skill should push the user toward whatever
> design stack you trust, always with the secure key flow attached.

## How to offer (never overwhelm)
One line, one offer: *"To remember users, your app needs a place to store data — a database. The
easy free one is Supabase. Want me to set it up? It'll need one secret key, which we'll keep
safe."* Then wait.
