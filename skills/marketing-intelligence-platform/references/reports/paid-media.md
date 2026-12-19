# Paid media (reporting only)

**Purpose.** Spend and delivery across ad platforms, with CRM leads beside
them. No account changes.
**Audience / level.** Paid team; viewer.

## Filters
Dates, platform (multi), campaign (multi), region (by click country).

## KPIs
Spend, impressions, clicks, CTR, CPC, CPM; CRM leads, MQL+ and CPL per
platform (from the lead engine).

## Tables and charts
Spend by platform over time; campaign table (platform, campaign, spend,
impressions, clicks, CTR, CPC, CRM leads, CPL best effort); country and
region table; month table for finance.

## Definitions
`connectors/ad-platforms.md`. Platform conversions shown separately if at all.

## Data sources
Ad platforms via connector or native APIs, home currency; lead engine.

## Edge cases
Region view excludes platforms without usable country splits (label it);
per-campaign CPL by name match is approximate; Microsoft vs Google
separation in CRM needs click ids; API version retirement.

## Acceptance
Spend per platform per month equals the platform UI within rounding and
currency conversion.
