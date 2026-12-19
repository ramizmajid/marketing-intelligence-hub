# Director monthly pack

**Purpose.** One month (or the current month to date) on two to three A4
pages for the board: a card per area with two to four figures, a trend arrow
and one sentence; "what happened this month" headlines; a watch list.
**Audience / level.** Directors; admin or editor by default.

**It defines no metric of its own.** Every figure is the source report's,
read from its saved copy where one exists, and links back to it.

## Cards (pick those the company has)
| Card | Figures | Source |
|---|---|---|
| Leads | Leads, MQLs, SQLs | Weekly performance monthly capture (lead engine incl. events) |
| Leads object funnel | Created, reached qualified, with a deal, qualified rate | Leads object snapshot |
| Pipeline and revenue | Company revenue won; marketing-sourced pipeline and won; influenced pipeline | Revenue snapshot; ROI attribution; influence |
| Marketing ROI | Cost, cost per MQL, pipeline per 1, won per 1 | ROI snapshot, lag 0 |
| Paid media | Spend, paid leads, CPL, cost per MQL by platform | ROI data |
| Web and search | Sessions, key events, search clicks, impressions | Web analytics and search console (live or saved) |
| Social | Impressions, engagement rate, new followers | LinkedIn report |
| Email | Sent, delivered, open rate, click rate | Email snapshot |
| Events | Event leads, events held, SQLs, attributed pipeline | Events snapshot |
| Companies influenced and target accounts | Companies, deals, target accounts, target pipeline | Influence snapshot |
| AI visibility | AI referral sessions and share, AI share of voice and rank | Web analytics; brand radar (today only, latest month only) |
| Plan vs actual | Plan position against even pace; roadmap actions done of due, overdue | Reverse pipeline tracker; plan items |

## Filters
Month picker (latest complete month default; current month offered as
"<Month> (month to date)"); region; product (applies only where the source
has it). Cards that ignore a filter say so.

## Comparisons
Month before; same month last year; FY to date only for figures that add up
over months (revenue, pipeline, costs, spend, sessions, clicks, events).
Deduplicated counts (leads, distinct companies) get no FY to date.
A comparison a source cannot make is "n/a" with the reason on hover.

## Month to date
Rules in `metrics/periods-and-comparisons.md`: 1st to yesterday, like-for-like
days in the previous month and last year; monthly-only sources show the value
without comparison; plan shown as running total plus **this month to date
against the month's plan pro-rated by days elapsed**. Period pill "1 to 16 Dec".

## Headlines and watch
Deterministic rules (minimum bases, 2% floor, top five; watch for plan behind
pace, overdue actions, wrong-way moves of 10%+). No AI needed.

## Storage
Whole pack saved per month (`director_pack_v1_<YYYY-MM>`); latest month stale
after a day, older after a week; month to date in its own row
(`..._mtd`), rejected when its through-day is not today, refreshed after 4
hours. Rebuild button for admins. No cron needed.

## Edge cases
Sources that start later (a new CRM object, 365-day social history, today-only
share of voice) show "Not available" with the reason. Print layout tested.

## Acceptance
Every card figure equals the source report for the same month and filters.
