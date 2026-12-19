# Search console

**Purpose.** Organic search demand and performance.
**Audience / level.** SEO team; viewer.

## Filters
Dates (ending at the last day with data), property, region (searcher
country), branded / non-branded / all, device.

## KPIs
Clicks, impressions, CTR, impression-weighted average position, branded share.

## Sections
Trend; queries table; pages table; countries; device split; new and lost
queries against the comparison; long-form question queries (a proxy for AI
search behaviour, labelled as such). Optional SEO and paid overlap: queries
where organic position is 3 or better while still paying, and paid keywords
with spend and no organic presence (exact text match).

## Data sources
Search console via connector or native API; ad platform keyword costs for
the optional overlap.

## Edge cases
2 to 3 day lag (cut both windows, print the last date); 16 months history;
withheld queries; subtract an included subdomain property if reported
separately.

## Acceptance
Totals equal the search console UI for the same property and dates.
