# Connectors overview

Every source is reached from the server, through one client module per
source, with keys from env. Pick tools per category at intake; the platform
works with any subset.

## Categories

| Category | Examples | Used for | File |
|---|---|---|---|
| CRM | HubSpot, Salesforce, Pipedrive, Dynamics 365, Zoho | Leads, lifecycle, deals, revenue, owners, events, email | `crm.md` |
| Data connector / warehouse | Supermetrics, Funnel, Windsor.ai, Fivetran, Coupler.io, Improvado, Airbyte, native APIs | One API for ads, analytics, search, social | `data-connectors.md` |
| Web analytics | GA4, Adobe Analytics, Matomo, Plausible, Piwik PRO | Sessions, users, channels, key events, AI referrals, regions | `web-analytics.md` |
| Search console | Google Search Console, Bing Webmaster Tools | Clicks, impressions, CTR, position, branded split | `search-console.md` |
| SEO platform | Ahrefs, Semrush, Moz, SE Ranking, Similarweb | Authority, referring domains, competitors, rank tracking | `seo-platforms.md` |
| Ad platforms | Google Ads, Microsoft Advertising, LinkedIn Ads, Meta, TikTok | Spend, impressions, clicks, campaign and country splits (reporting only) | `ad-platforms.md` |
| Email / marketing automation | CRM email, Mailchimp, Klaviyo, Marketo, Account Engagement, Brevo | Sends, deliveries, opens, clicks, by region | `email-marketing-automation.md` |
| Social | LinkedIn page, YouTube, Google Business Profile | Organic reach and engagement, followers, video, local search | `social.md` |
| Events / webinars | CRM marketing events, CRM events apps, Zoom, ON24, Livestorm, Eventbrite, badge scanners | Event leads, attendance, event ROI | `events-webinars.md` |
| AI visibility / brand radar | Ahrefs Brand Radar, Semrush AI toolkit, Profound, Peec, Otterly, CRM AEO tools | Share of voice and citations in AI answers | `ai-visibility.md` |
| Session analytics | Microsoft Clarity, Hotjar, FullStory | Behaviour: rage clicks, dead clicks, scroll depth | `session-analytics.md` |
| Site speed | PageSpeed Insights API, CrUX | Core Web Vitals per page | `site-speed.md` |
| LLM provider | Anthropic Claude, OpenAI, Google, Azure OpenAI | Optional narrative drafts, notes summariser | `llm-narratives.md` |
| Hosting and database/auth | Vercel, Netlify, Cloudflare, AWS; Supabase, Postgres + auth, Firebase | Runtime, cron, storage, sign-in | `hosting-and-database.md` |
| BI embeds | Looker Studio, Power BI, Tableau, CRM dashboards | Portal entries | `bi-embeds.md` |

## Connection patterns

| Pattern | When | Notes |
|---|---|---|
| **Server API key / private app token** | Most sources (CRM private app, connector API key, SEO API token) | Env var, server-only, least scopes needed |
| **OAuth with refresh token** | Native Google Ads, GA4, LinkedIn APIs | Store the refresh token in env or an encrypted table; rotate when it expires; the system page shows the error |
| **Service account** | GA4 and Search Console native APIs | Add the service account email as a user on the property; key in env with newline handling |
| **Data connector** | Many ad/social/analytics sources through one key | Each source has a data source id, an account id and sometimes the login the connector holds it under: keep all three in env/config |
| **MCP connector** | Exploring data with an AI assistant, ad hoc analysis | Great for probing fields and answering one-off questions; the app itself should call APIs directly, because MCP sessions are user-scoped and interactive |
| **Warehouse** | Data already lands in BigQuery/Snowflake | Query the warehouse from the server; treat it as the connector |
| **File upload** | Sources with no API (exported opportunities, plan spreadsheets) | Editor role, validate columns, upsert on a natural key so re-uploads replace |

## Rules for every client

1. `import "server-only"` (or equivalent) so it can never ship to the browser.
2. Timeout every call; retry 429 and 5xx with exponential backoff and jitter;
   respect documented rate limits with pacing.
3. Return typed rows; normalise numbers (`Number(x)` with finite check) and
   dates (ISO day strings, stated time zone).
4. Never throw past the builder: return `{ rows, warning }` so the report
   can show "Not available: <reason>".
5. Log the request shape (source, fields, dates), never the key.
6. Pin account/page/property ids in config: one login often sees unrelated
   accounts.
7. Probe before you build: list fields, try a two-day window, check that
   the date filter is actually applied (some report types ignore it).

## Caching

- Daily snapshot per report (see `architecture/data-layer-and-snapshots.md`).
- In-memory cache (minutes) for repeated identical calls within one build.
- Keep history tables for rolling-window sources.
- Cache rates and reference data (FX rates for a past day never change).
