# Website migration / merger impact

**Purpose.** Plain numbers before and after a website change (domain merger,
replatform, relaunch): for each metric, the period after, the comparison
period, the absolute change and the % change. Numbers only: no modelled
"expected impact", no CMS or redirect write features.
**Audience / level.** Web team and leadership; viewer.

## Windows
- Go-live date in one constant (config).
- Presets: first 7, 30, 60, 90 days (from go-live, capped at yesterday), since
  go-live, custom (clamped to go-live and yesterday). Both ends included.
- **Compare switch**: previous period (same number of days immediately before
  the window) or same period last year (same dates, 29 Feb to 28 Feb).
- Where a source lags (search console), cut both windows to the same number of
  days and print the last date in the section footer.

## Change
Absolute = after - comparison (rates in points); % = absolute / comparison;
"-" when the comparison is zero or missing.

## Sections
| Section | Metrics |
|---|---|
| Web traffic | Sessions, users, engaged sessions, engagement rate, key events, sessions by channel (new domain's property) |
| Search | Clicks, impressions, CTR, average position (impression-weighted), branded and non-branded clicks (new domain property; subtract included subdomains reported elsewhere) |
| Leads and forms | Form contacts (CRM contacts with first conversion in the period), website leads, MQL+ and SQL from the lead engine (website only) |
| Paid media | Impressions, clicks, spend, CTR, paid form leads, cost per paid form lead |
| Authority | Referring domains, domain rating (latest reading in each period) |

**Honest lead comparison:** if a lead object (for example a CRM Leads object
filtered to website origins) exists only after go-live, compare it with the
closest equivalent before (contacts created from a form with a website contact
origin), name both on the page, and count each person once per period. Do not
use web analytics key events across the change if their setup changed.

## Region
Office regions by country per source (visitor, searcher, ad click, lead
region); sources that cannot split (SEO platform, some ad platforms) show all
regions, labelled.

## Data
Two background jobs (traffic/search/paid/authority; leads) building on demand
with progress, cached per window and comparison.

## Acceptance
Each "after" figure equals the source report for the same dates.
