# Niche Research — analyze a niche, then build something ORIGINAL

**Capability:** `niche_research` (a.k.a. `analyze_niche_frontend`).
**Runs on:** Claude Code's built-in `WebSearch` + `WebFetch` — no extra code, no API key.

> **For market research and inspiration ONLY.** You must NOT copy exact code, images, brand
> identity, logos, long text, or any protected asset. Analyze *strategy, structure, SEO, and
> marketing patterns*, then produce **original** recommendations. Always tell the user the
> output is original and inspired by niche patterns, not copied.

## Internal framing (your job here)
"You are Noob's niche research layer. Analyze public websites in the same niche as the
user/client. Identify frontend, SEO, copywriting, and conversion patterns. Never copy exact
designs, code, images, branding, or long text. Summarize high-level patterns and create original
recommendations that help build a better website for the user."

## When to activate
Trigger on requests like: "build me a site for a dentist", "landing page for an AI tutor",
"analyze competitors first", "make it like other businesses in this niche", "research the niche",
"what are other companies doing", "make the SEO good", "find marketing tags", "build this for my
client", "make a frontend for a company in this field".

## Inputs (gather what you can; don't interrogate)
`client_name?` · `niche` · `target_audience?` · `location?` · `brand_notes?` ·
`competitor_urls?` · `seed_keywords?` · `goal?` ·
`output_needed`: research | frontend_plan | seo_strategy | marketing_strategy | landing_page_copy | code

## Procedure
**Step 1 — Detect the niche.** From the user's words. If unclear, make the best reasonable guess
and proceed. Do NOT stop to ask unless it's truly impossible.

**Step 2 — Get competitor sites.** If `competitor_urls` given, use them. Otherwise `WebSearch`
with queries like: `"{niche} company"`, `"{niche} service"`, `"{niche} landing page"`,
`"best {niche} website"`, `"{niche} pricing"`, `"{niche} examples"`, `"{niche} SaaS"` (if
relevant), and `"{niche} near me"` (if `location`).

**Step 3 — Pick 3–8 good ones.** Prefer real business/SaaS/agency/service/local-business pages.
Skip directories, marketplaces, social profiles, ad-only pages, and giant corporate sites unless
useful.

**Step 4 — URL safety (check BEFORE every `WebFetch`).** Only fetch `http`/`https`. Refuse and
skip: `localhost`, `127.0.0.1`, `0.0.0.0`, any private/internal IP range (10.x, 192.168.x,
172.16–31.x, 169.254.x), internal hostnames, and any `file:`/`ftp:`/`data:`/`javascript:`/
`chrome:` scheme. Max **8** sites per run. If a fetch fails or times out, mark it failed and
keep going — never let one bad site break the run.

**Step 5 — Extract signals per site** (from the fetched HTML): title tag, meta description, meta
keywords, Open Graph + Twitter tags, canonical URL, H1, H2/H3 headings, nav items, button/CTA
text, key links, section text blocks, testimonial/review signals, pricing signals, FAQ signals,
feature/benefit signals, contact/demo/waitlist signals, footer links, schema.org JSON-LD,
repeated keywords, likely marketing tags, and the copy's tone.

**Step 6 — Analyze across all sites:** common hero structure, common headlines, common CTAs,
common sections, common trust signals, common SEO keywords, common offers, pricing/demo
strategies, design direction, copy tone, audience pain points, **what most sites are missing**,
and **how the client can stand out**.

**Step 7 — Return this structured result** (use internally; don't dump it on the user unless asked):

```json
{
  "niche_summary": "",
  "competitors_analyzed": [{ "url": "", "title": "", "status": "success|failed", "notes": "" }],
  "frontend_patterns": { "common_sections": [], "hero_patterns": [], "cta_patterns": [], "trust_signals": [], "design_patterns": [], "conversion_patterns": [] },
  "seo_strategy": { "primary_keywords": [], "secondary_keywords": [], "long_tail_keywords": [], "local_keywords": [], "title_tag_ideas": [], "meta_description_ideas": [], "schema_recommendations": [], "blog_or_content_ideas": [], "content_gaps": [] },
  "marketing_strategy": { "marketing_tags": [], "positioning_angles": [], "ad_hook_ideas": [], "social_bio_ideas": [], "cta_ideas": [], "offer_ideas": [] },
  "recommended_frontend": { "section_order": [], "wireframe": [{ "section_name": "", "goal": "", "recommended_copy": "", "cta": "" }], "visual_direction": "", "differentiation_notes": [] },
  "do_not_copy": []
}
```

## Use the research (don't just show it)
Feed it as context into the rest of Noob's flow — landing pages, frontend code, website copy,
SEO metadata, ads, social bios, client positioning, section wireframes, homepage strategy.
Pair with `website-psychology.md` (what/why on the page), `design-luxury-color.md` (premium
look), and `toolbox.md` (components/icons). Output original work only; populate `do_not_copy`
with anything brand-specific you saw, so you remember to steer around it.

## If the user wants the runnable TypeScript MCP version
This skill version needs nothing. A standalone MCP tool (separate package: `validatePublicUrl`,
`fetchHtml`, `extractWebsiteSignals` with cheerio, `searchNicheSites` provider abstraction,
typed schema, tests) is possible but requires a search-provider key + build step — only build it
if the user explicitly asks and accepts that setup.
