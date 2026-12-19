# KPI dashboard

**Purpose.** A fast, fixed set of KPIs with trends and a definitions page
generated from the metrics registry.
**Audience / level.** Marketing team; viewer.

## Pages
- `/kpi`: KPI tiles for the selected window (last week, last 4 weeks, month,
  quarter, FY to date) with sparkline and change.
- `/kpi/channels`: leads, MQL+, spend and CPL by canonical channel.
- `/kpi/definitions`: the registry rendered from code.
- `/kpi/data-integrity`: metrics consistency (cached vs live), fill rates of
  key CRM fields.

## KPIs
Leads, MQL+, SQL (via `getLeadMetrics()`), spend and CPL per platform, search
clicks and impressions, sessions, lifecycle entries (point in time), email
open and click rate.

## Data
A window cache (for example 12 hours TTL) for speed and a weekly snapshot
table for trends (one row per ISO week, written by a Monday cron, back-fill
endpoint `?backfill=N` that omits point-in-time values which cannot be
reconstructed).

## Edge cases
If the KPI page counts website leads only while the lead explorer's overall
includes events, name the tiles differently ("website leads") or reconcile.
Cached copies lag live figures: link to the consistency check.

## Acceptance
Every tile has a registry entry; consistency check within 2%.
