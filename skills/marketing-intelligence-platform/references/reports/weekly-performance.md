# Weekly performance

**Purpose.** The marketing team's weekly (and monthly) story for the
management meeting: leads, stage mix, channels, paid, content, pipeline and
influence, with a notes box.
**Audience / level.** Marketing team and managers; viewer.

## Filters
Granularity: week (Monday to Sunday), business week (optional, for example
Friday to Thursday, its own keys), month, FY; period picker; region.

## KPIs
Leads, MQL+, SQL (lead engine, website + events, deduped within the period),
paid spend and CPL by platform, sessions and key events, influenced pipeline
and won, target accounts engaged.

## Sections
- Lead distribution: by stage, channel, region, product; vs previous period.
- Paid: spend, clicks, leads, CPL per platform.
- Content: top pages or assets by leads (content type tagging).
- Pipeline: marketing-sourced and influenced pipeline, won, lost.
- Target accounts: table of accounts with activity, and a total that equals
  the rows beneath it (capture both from the same snapshot).
- Notes box: editable commentary stored in its **own** table keyed by period,
  so nightly rebuilds never overwrite it. Optional LLM draft from the
  computed figures with an input fingerprint ("figures unchanged" on Refresh).

## Storage
Nightly capture into a performance snapshots table, one row per period key
(`w-YYYY-MM-DD`, `bw-YYYY-MM-DD`, `m-YYYY-MM`). Captured columns added later
are NULL for older rows: show "-" (not measured), not zero; Refresh rebuilds a
period from source.

## Data sources
Lead engine, ad platforms (connector), web analytics, influence snapshot, CRM deals.

## Edge cases
Never redefine an existing week key (it restates stored history); add a new
granularity instead. Week numbering follows the fiscal year (week containing
FY start = W1).

## Acceptance
Monthly rows match the lead explorer for the same month and settings.
