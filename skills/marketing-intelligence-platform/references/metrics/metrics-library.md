# Metrics library

The point: anyone can explain any figure on the platform without asking the
person who built it.

## Which source is authoritative

1. The code wins over prose, always.
2. The lead engine's own doc (rule by rule) is authoritative for leads,
   stages, exclusions, dedupe and events.
3. `docs/METRICS.md` is authoritative for everything else.

## The metric contract

| Where | What |
|---|---|
| `lib/metrics/definitions.ts` | Registry: id, label, formula in words, source, grain, unit, direction (higher or lower is better, or neutral), caveats. Also canonical channel labels, canonical windows, shared arithmetic (`deltaPct`, `costPer`, `perPound`) |
| `lib/metrics/contract.ts` | `getLeadMetrics()`: the one way server code obtains lead numbers; reports provenance (live or cache, age) |
| `lib/metrics/__tests__/definitions.test.ts` | Locks the registry; a failing test means a definition changed |
| `/kpi/definitions` page | Renders the registry from code |
| `/admin/system` metrics consistency | Recomputes canonical figures and compares cached copies; flags gaps over 2% |

Rules: no surface re-implements lead classification or dedupe; cross-surface
windows come from one `resolveWindow()`; channel labels from one list;
changing a definition updates the registry, `docs/METRICS.md` and the test.

## `docs/METRICS.md` template

```markdown
# How the numbers are produced
## Which document is authoritative
## The metric contract
## 1. Lead            (see metrics/lead-definition.md)
## 2. Lead stage
## 3. Lead source (channel)
## 4. Source / medium and Direct minimisation
## 5. Campaigns and placeholders
## 6. Cost per lead
## 7. Lifecycle stage movements
## 8. Search metrics
## 9. Pipeline and revenue attribution
## 10. Revenue, FX and money hover
## 11..n. One section per report (figure | definition table, scope, filters, limitations)
## Regions
## Known limitations and open questions
```

Each report section uses a two-column table: **Figure | Definition**,
followed by **Limitations**. Write limitations out loud rather than defending
a number.

## Core definitions (generalised)

| Metric | Definition |
|---|---|
| Lead | A person who did one of the defined lead actions in the window, after exclusions and dedupe (`lead-definition.md`) |
| MQL+ | Leads at MQL or SQL stage |
| SQL | Leads at SQL stage |
| Lifecycle "entered" | Ever passed through a stage (stage-entered date present), so a customer still counts in lead, MQL, SQL |
| Moved to next | Entered this stage and the next one |
| Combined MQL/SQL | The earliest of the MQL and SQL entered dates, so a contact who skipped MQL counts once, when it became sales-ready |
| CPL | Platform spend / CRM leads attributed to that platform in the same window |
| Cost per MQL | Cost / MQLs in the same window (state which cost) |
| CTR, CPC, CPM | Clicks / impressions; spend / clicks; spend / impressions x 1000 |
| Engagement rate (web) | Engaged sessions / sessions over the period |
| Open rate, click rate | Opens / delivered; clicks / delivered |
| Search CTR | Clicks / impressions; position impression-weighted |
| Revenue | Closed-won deal value in home currency, dated by close date in the business time zone |
| Win rate | Won / (won + lost) by count, deals closed in the period |
| Sales cycle | Median days created to won |
| Weighted pipeline | Open deal value x stage probability |
| Year-end projection | Won to date x (last year's full year / last year to the same point); straight-line run rate beside it |
| New customer | A company with no won deal before the selected year |
| ROI (marketing) | Won revenue / cost, shown as "won per 1 unit of cost"; pipeline per 1 unit beside it |
| Change | Absolute = current - comparison; % = absolute / comparison; "-" when the comparison is zero or missing; rates in percentage points |
| Status (RAG) | Against a target where one exists (at or past green, within 10% amber, else red); otherwise against the previous period (no worse than 5% green, 5 to 20% amber, worse than 20% red). Neutral metrics (spend) get no status |

## Data honesty rules

- "Not available" with the reason; never a made-up zero.
- A dash means "not measured", not "none".
- Point-in-time figures labelled; not summed.
- Two definitions of the same word (for example "leads" with and without
  events) must be named differently on screen or reconciled.
