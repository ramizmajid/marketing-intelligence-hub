# Revenue

**Purpose.** Company-wide revenue (not marketing's share): won, pipeline,
win rate, cycle, projection, partners, new customers.
**Audience / level.** Leadership and sales; editor.

## Filters
Product, sales office, channel (direct/indirect), each multi-select (none =
all). Period presets (today, yesterday, this/last week, month, fiscal quarter,
FY, last 7/30/90 days, last 12 months, custom), never past today; remembered
in the browser. Comparison: same period last year or previous period, hidden
before the CRM's data starts.

## Figures
| Figure | Definition |
|---|---|
| Revenue | Closed-won value in home currency (FX module, never the CRM copy), dated by close date in the business time zone; won = order booked |
| Win rate | Won / (won + lost) by count |
| Sales cycle | Median days created to won (deals open at least a day), with same-day share beside it |
| Weighted pipeline | Open value x stage probability; open deals with no close date in the pipeline but in no month |
| Year-end projection | Won to date x (last year full / last year to same point); run rate beside |
| New customer | Company with no won deal before the selected year |
| Partner revenue | Deals marked indirect, else company partner type/stage; a minimum when the field is patchy (state fill rate) |

Trend lines up the current and comparison periods bucket by bucket (days to a
month, weeks to about six months, months beyond).

## Tables
Won deals (name, company, amount with money hover, original currency, owner,
office, product, close date), by product, by office, by channel, top
customers, open pipeline by month.

## Exclusions
Inter-company deals and test pipelines; print them.

## Data sources
CRM deals, companies, owners, pipelines (stage probabilities); FX rates.

## Acceptance
Won total equals a CRM report of closed-won for the period after conversion
and exclusions.
