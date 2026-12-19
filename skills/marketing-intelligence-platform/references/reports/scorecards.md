# Region and product scorecards

**Purpose.** One card per region and per product/proposition, a sortable
matrix of the same figures, and a month-by-month drill-down per card linking
to source reports pre-filtered.
**Audience / level.** Regional and product leads; editor.

## Periods
FY, then month, fiscal quarter or FY to date, capped at today. Previous
period trimmed to equal days while running; last year = same dates. No
last-year comparison before data starts.

## Figures per card
| Figure | Definition |
|---|---|
| MQLs, SQLs | ROI lead rows (lead engine website + events) deduped over the period; MQL = MQL+ |
| Sales leads | Leads object records created in the period, tests out (Not available before the object existed) |
| Pipeline, won | ROI attributed deals: pipeline created in period, won closed in period, home currency, money hover |
| Paid spend | Connector spend split by ad country with the monthly-shape rule |
| Paid cost per MQL | Paid spend / MQLs from paid channels |
| Paid ROI | Won from paid-credited deals / paid spend |
| Web sessions, key events | Web analytics by visitor country |

Region basis differs per figure (lead region, lead market, ad country, visitor
country): say so. Products: lead's product (stored property, else
classifier, else Not set); top five products by MQLs, then "All other", then
"Not set". Spend, ROI and web are Not available by product.

## Trend and status
Whole-percent change vs previous period and last year, coloured by metric
direction (lower is better for cost per MQL; spend neutral). Status vs target
if one exists, else vs previous period (5% / 20% bands).

## Data sources
Reuses saved ROI, leads object, revenue snapshots; connector spend; web
analytics by day and country. Rebuild ROI inside the build if stale.

## Acceptance
Sum of region cards equals the all-regions total (Other included).
