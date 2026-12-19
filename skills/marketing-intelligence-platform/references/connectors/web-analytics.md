# Web analytics

Examples: GA4, Adobe Analytics, Matomo, Plausible, Piwik PRO.

## Used for

Web analytics report, AI referral traffic, scorecards (sessions and key
events by region), brand and visibility, director pack, migration impact.

## Data it must supply

| Grain | Fields |
|---|---|
| Day x property | sessions, total users, new users, engaged sessions, views, key events (conversions), average engagement time |
| Day x default channel group | sessions, engaged sessions, key events |
| Day x source / medium | sessions, key events (AI referral detection reads source) |
| Day x country | sessions, users, key events (region filter) |
| Day x landing page | sessions, engagement, key events |
| Day x device | sessions |

## Connection

- **GA4**: Data API with a service account added to each property, or via
  a data connector. Several properties (sites) can be merged into one
  "estate" view; let the user choose sites.
- **Adobe**: Analytics 2.0 API with an OAuth server-to-server credential.
- **Matomo / Plausible / Piwik PRO**: token-based HTTP APIs.

## Definitions

- Engagement rate = engaged sessions / sessions, over the period (never an
  average of daily rates).
- Users summed by day count a person on two days twice; say so, or query the
  period total separately.
- Channel folding (keep it in one shared module): Organic search, Direct,
  Referral, Paid, Email, Social, AI assistants, Other and unassigned.
- **AI referral**: source matches a host list such as `chatgpt`, `openai`,
  `perplexity`, `gemini.google`, `copilot`, `claude.ai`, `deepseek`,
  `mistral`, `you.com`, `phind` (keep it in one constant and test it).

## Gotchas

- Key events configured differently before and after a site change make
  before/after comparisons invalid; prefer CRM form contacts for lead counts
  across a migration.
- Thresholding and sampling can hide small rows; totals still include them.
- Data for today is partial; end ranges at yesterday for comparisons.
- Bot traffic spikes from one country distort regional splits; show the
  country table so they are visible.
