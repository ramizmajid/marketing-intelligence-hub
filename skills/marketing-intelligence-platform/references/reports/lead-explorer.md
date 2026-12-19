# Lead explorer (lead funnel)

**Purpose.** The source of truth for "leads": every lead row with its stage,
source, campaign, region and product, how it was classified, and what was
excluded or deduplicated.
**Audience / level.** Marketing ops and team; viewer (limited: summaries).

## Filters
Date range and time zone (business time zone default), presets (this week,
last week, this month, last month, this quarter, FY to date, last FY),
optional "include full form submission crawl", then client-side filters:
form, region, product, lead source, source, medium, stage, country, free-text
search (company, email, message, name). Event picker for event rows.

## KPI bands
| Band | Rows | Cards |
|---|---|---|
| Overall | Website + event rows | Leads, MQL+, SQL, core (optional) |
| Digital | Website rows | plus meetings, inbound emails |
| Events and webinars | Event rows (one per attendee per event) | plus distinct people |

## Tabs and tables
- Leads table (DataTable, CSV) with "Removed duplicates" table (reason, kept
  row's date, stage, source, form).
- Stage distribution: by stage x source/medium (adjusted with Direct
  minimisation), by channel, by region, by product.
- Digital campaigns: platform and campaign, leads, MQL+, CPL (platform CPL
  reliable, campaign CPL best effort).
- Contact origin section (if the CRM has the property).
- Events: per event attendees, MQL, SQL, distinct totals.
- Fiscal year tab: monthly tables for the FY so far, streams (overview, web
  forms, events, webinars, inbound email), regional tables. Dedupe across the
  FY (label it).
- Trends: weekly snapshots.
- Diagnostics: per-path counts, excluded rows, classification reasons,
  forms crawled, failures.

## Definitions
All in `metrics/lead-definition.md`. Summary in an in-app explainer generated
from the same constants (an explainer written by hand goes stale).

## Data sources
CRM contacts, forms, meetings, marketing events; ad platforms for CPL spend
(editor-only enrichment may degrade silently); optional ad API to resolve
numeric campaign ids.

## Performance
Pre-build saved copies each morning for every preset and the FY tab, keyed by
start, end, time zone and crawl flag; delete earlier days' copies. Long
builds need a long function timeout or a worker.

## Edge cases
Crawl on vs off changes counts and stages; event time zone (UTC) vs website
(local); inbound re-dating before dedupe; blank emails kept; filter options
must include event values or a source filter drops events.

## Acceptance
Fixture tests for every rule; one month reconciled against CRM lists with
differences explained (exclusions, dedupe, paths).
