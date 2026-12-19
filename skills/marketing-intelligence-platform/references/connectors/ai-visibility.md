# AI visibility and brand radar

Examples: Ahrefs Brand Radar, Semrush AI toolkit, Profound, Peec AI, Otterly,
CRM answer-engine (AEO) tools.

## Used for

AI referral traffic and AI visibility report, brand and visibility, director
pack.

## Data it must supply

| Grain | Fields |
|---|---|
| Date x brand (you and tracked competitors) | share of voice, mentions, impressions |
| Date x engine (ChatGPT, Gemini, Perplexity, AI Overviews, AI Mode, Copilot, Claude) | share of voice, mentions |
| Cited domain / cited page | citations count |
| Date | AI citations count for your domain |

## Connection

API token server-side, usually with a report or project id that defines the
prompt set and the competitors. Some tools (for example certain CRM AEO
features) are only reachable through an MCP connector, not a public API:
show them as "not available in the app" and read them manually.

## Rules

- Share of voice is the vendor's measure over a fixed prompt set: a sample of
  answers, not traffic. Brand shares need not sum to 100%.
- It is a **point-in-time reading**: report the last reading in the period,
  never a sum. Store readings daily or monthly; many endpoints give today only.
- Keep **visits** (web analytics AI referrals) and **answers** (brand radar)
  in separate panels; they answer different questions.
- Engines tracked can change when the prompt set changes; note it.

## Gotchas

- Today-only endpoints mean history starts at your first build; back-fill
  monthly readings where the API allows.
- Engines may be switched off in the vendor report; the app's engine list
  must match.
- Bing/Copilot citation data may need its own source.
