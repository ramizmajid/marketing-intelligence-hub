# Reverse pipeline / plan vs actual

**Purpose.** Work backwards from a revenue target: what pipeline, SQLs and
MQLs are needed, and are we on pace? Plus a tracker of orders against plan.
**Audience / level.** Leadership; editor.

## Inputs
- Targets by line (market, product, channel) over a span (start date, order
  cut-off), entered in a table or config.
- Historical conversion rates (MQL to SQL, SQL to opportunity, win rate,
  average deal size, cycle length) from the company's own last 12 months.

## Tables
1. **Reverse funnel**: per line, target, won so far, remaining, required
   pipeline (remaining / win rate), required SQLs and MQLs, and actuals beside.
2. **Plan tracker**: orders since the plan start matching the plan lines,
   weekly need (what is left / weeks left, this week included), even pace
   (straight line from zero to the target at the cut-off), position against
   even pace, a weekly chart.
3. **Roadmap actions** (optional): dated plan activities, done vs due by the
   end of their quarter, overdue.

## Filters
Region, product, channel. Under filters, the target is the selection's share
line by line: a line taken whole keeps its target, a line ruled out drops, a
line taken in part counts for that part's share of the line's orders over the
last 12 months; the weekly number scales the same way.

## Definitions
Weeks Monday to Sunday (first and last weeks partial); pro-rated month plan in
`metrics/periods-and-comparisons.md`.

## Data sources
Revenue snapshot (deals, home currency), lead engine and ROI for funnel actuals.

## Edge cases
A plan quoted in an email will not match CRM: show the CRM figure for the same
dates beside the quoted one. A plan with activities but no numeric targets:
say "plan" means actions, and compare figures with the previous period.

## Acceptance
Tracker won-to-date equals the revenue report for the same dates and lines.
