# CRM Leads object funnel

**Purpose.** Report the CRM's sales-owned Leads object (separate from
contacts and from the marketing lead engine): how many leads were created,
how far they progressed, who owns them, how fast they are worked, and what
they turned into.
**Audience / level.** Sales and marketing managers; editor.

## First, probe the object
Before building, measure on live data and write findings (aggregates only):
stages in the pipeline and how many are used; fill rate of lead origin,
disqualification reason, lead type and label; owner spread; share with a
contact, a company, a deal; date of the first record. Report a verdict per
property: report it now, or not yet.

## Stages
Typically New, Attempting, Connected, Qualified, Disqualified. Map stage ids
to names in one function (unknown id reads as New) and check against the
pipeline definition. Nearest lifecycle equivalents: New = MQL arrival,
Attempting/Connected = SAL, Qualified = SQL, associated deal = opportunity.

## Figures
| Figure | Definition |
|---|---|
| Created / reached a stage | Leads created in the period (business-day time zone), and of those, ever entered each stage (stage-entered date, falling back to current stage). A cohort view: counts rise as leads move on |
| Conversion | Each step as a share of the previous and of created |
| Leads by owner | Per owner: total, then one column per **current** stage (they add up to the total), % worked = not New / total, median days to first move, median first touch, stale, with a deal |
| Still new | Created in the period and still New; drill-down oldest first with days waiting; CSV |
| Lead origin | Lead origin property; "Direct traffic" read as unattributed |
| Contact origin | The primary contact's origin, as its own section |
| Disqualification reason | On currently disqualified leads; fill rate |
| Time in stage, stale | Days since current stage entered; stale = open with no activity and no change for over N days (default 14) |
| First touch | Time to first outreach where set |
| Deals and won revenue | Associated deals, converted to home currency, money hover |

## Honest comparisons
Previous period from the same object only, never from contacts. The object
started on a date: a comparison window ending before it shows **Not
available** (hover: "The Leads object started on <date>"); one starting
before it is **Partial** with the coverage date. The owner stage table KPIs
count stages **ever reached**; the table counts **current** stage: label both.

## Data sources
CRM Leads object search split by created-date windows under the cap, owners,
leads-to-deals associations, primary contact batch read. Needs the leads read
scope. Store lead names (strip any email or phone from them); never store
emails or phone numbers.

## Edge cases
Test leads (name contains the word "test") out and counted. Skipped stages
happen; stage history is mostly but not strictly reliable.

## Acceptance
Created count equals a CRM list of leads by created date; owner table rows
add up to the total.
