# Marketing ROI

**Purpose.** Every channel's cost against what it produced, per fiscal year.
**Audience / level.** Marketing leadership and finance; editor (editors and
admins enter costs).

## Inputs
- Paid media cost by month and platform (connector, home currency).
- Other costs by month and category (events, agencies, tools, content, email,
  other) in a costs table; CSV import; editor role.
- Leads, MQLs, SQLs from the lead engine (website deduped across the range,
  events not deduped), channel = lead source.
- Pipeline and won from the marketing pipeline attribution, each deal once,
  credited to one channel.

## Figures
Cost per lead/MQL/SQL; pipeline per 1 unit of cost; ROI = won / cost; shares
of total cost and of attributed pipeline. No cost or no count = n/a.

## Options
Lag 0 to 3 months (cost month m against outcome month m + lag; future months
flagged). Product filter (paid and untagged costs stay whole). Missing-cost
prompts.

## Storage
One saved copy per FY; current FY rebuilt daily; past FYs on demand.

## Caveats on the page
`metrics/attribution.md` list; shared costs only in overall; ROI understated
where costs are complete and attribution is partial.

## Acceptance
Monthly paid cost equals the paid media report; lead counts equal the lead
explorer for the same range and settings.
