# Marketing pipeline

**Purpose.** Pipeline and revenue fed by marketing leads, from CRM deals
and/or uploaded lead and opportunity exports (for teams whose opportunities
live in another system).
**Audience / level.** Marketing ops, finance; editor (uploads), admin (row
editor).

## Two inputs
1. **Automatic**: lead engine population linked to CRM deals by the native
   contact-to-deal association, any-touch with a lookback
   (`metrics/attribution.md`). Daily snapshot table.
2. **Uploads**: CSV/XLSX of leads and opportunities. Validate columns, map
   headers, upsert on a natural key (so re-uploads replace, not duplicate),
   store source currency and the historical FX rate used per row.

## Figures
Pipeline (value of attributed deals created in the period), won (closed won
in the period), open, lost, win rate, by channel, region, product, campaign;
lead-to-opportunity conversion; time from lead to deal.

## Missing-data finder (admin page)
- Per-field counts of blanks for leads and opportunities (region, product,
  amount, currency, close date, owner, source).
- Filter rows missing any or all of selected fields; search; CSV via
  DataTable; load every row (capped, for example 20,000).
- Row editor below it to fix values; every edit logged.

## Edge cases
Deals out of the lookback window shown as "out of window"; a deal linked to
several leads counted once; inter-company deals excluded; currency converted
per row at the deal date.

## Acceptance
Upload the same file twice: row count unchanged. Totals match the CRM for a
closed month within the attribution rules.
