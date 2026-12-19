# Companies influenced / ABM target accounts

**Purpose.** Which companies and deals marketing touched, which channels,
sourced vs in-flight, and how target accounts are covered.
**Audience / level.** Marketing and sales leadership; editor.

## Tabs
Overview (influenced deals, value, won, open by create or close date),
channels (first, last, all touch), deals table, companies table, target
accounts (coverage ladder, intent score, activity), data readiness (fill
rates of the fields relied on, capability checks, stage velocity with and
without marketing engagement).

## Definitions
`metrics/attribution.md` section 2: company-level matching with confidence,
per-channel lookbacks, sourced vs in-flight side by side, all-touch totals
exceed the overall by design, qualified influence only from buying signals,
direct vs indirect excludes deals with no sales type (coverage stated).

## Data
Daily sync: CRM companies, deals and marketing contacts (incremental, full
refresh weekly) plus ad spend, matched into influenced deals. Store as a
gzipped snapshot in private storage with dated archives; the browser
downloads it by signed URL and computes tabs. Other reports (weekly
performance) roll up the same snapshot so they never disagree.

## Edge cases
Wrong fuzzy matches: rejection list. Monthly ad visibility dates flagged
approximate. Person-level social engagement is not available from any API.
Snapshot is a full browser download: watch size.

## Acceptance
Influenced deal count reproducible from the snapshot; target account totals
equal the sum of their rows.
