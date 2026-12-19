# Search console

Examples: Google Search Console, Bing Webmaster Tools.

## Used for

Search console report, brand and visibility, SEO and paid overlap (optional),
AI traffic (long-form questions as a proxy), migration impact, director pack.

## Data it must supply

| Grain | Fields |
|---|---|
| Day x property | clicks, impressions, CTR, position |
| Day x country | clicks, impressions (region filter) |
| Query (period) | clicks, impressions, CTR, position |
| Page (period) | clicks, impressions, CTR, position |
| Day x branded/non-branded | clicks, impressions (with a brand keyword list) |

## Connection

Native API with a service account added as a user on the property, or via a
data connector. Prefer the **domain property** (`sc-domain:example.com`); if
a URL-prefix property is removed, retry the other form once on an "isn't
available" error.

## Definitions

- CTR = clicks / impressions over the period.
- Average position is **impression-weighted** when aggregated.
- Branded = query contains a brand term as a whole word (keep the list in
  config); withheld (anonymised) queries are in neither branded nor
  non-branded, but are in the totals.
- If a domain property includes a subdomain you report separately (for
  example a training site), subtract that property by day and never go below
  zero.

## Gotchas

- **Data lags 2 to 3 days.** Cut both the window and the comparison to the
  last day with data, and print that date in the footer. Week-on-week views
  should use lag-adjusted windows (for example days 9 to 2 against 17 to 10).
- **History is about 16 months.** Comparisons further back are "Not
  available"; store daily rows if you need longer.
- Low-volume queries are withheld; query tables do not add up to the total.
- AI Overviews and AI Mode are merged into web search; there is no separate
  AI search appearance to filter on.
