# SEO platform

Examples: Ahrefs, Semrush, Moz, SE Ranking, Similarweb.

## Used for

SEO authority report, brand and visibility (competitor search visibility),
migration impact (referring domains, domain rating), AI visibility if the
platform has a brand radar product.

## Data it must supply

| Grain | Fields |
|---|---|
| Domain x date (weekly or monthly readings) | domain rating/authority, referring domains, backlinks, organic keywords, estimated organic traffic |
| Competitor x date | the same for 3 to 10 named competitors |
| Rank tracker (project) | tracked keywords, position, share of visibility, estimated traffic |
| Top pages | URL, estimated traffic, keywords, referring domains |
| New and lost referring domains | domain, first seen, lost date, authority |

## Connection

API token server-side (Ahrefs API v3, Semrush API units, Moz Links API,
SE Ranking API, Similarweb API). Most charge per row or unit: cache weekly
readings in a history table and never query on page load.

## Gotchas

- Readings are estimates and change when the vendor re-indexes; show trends,
  not single-day jumps, and label "estimated".
- Domain vs subdomain scope matters: pick "domain and all subdomains" or a
  specific host and keep it fixed.
- API units run out silently on some plans; record units used per run.
- Store readings: most endpoints give current values, history costs extra.
- Keep keyword research and audit tooling out of this platform (out of scope).
