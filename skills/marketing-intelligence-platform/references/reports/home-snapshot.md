# Home page snapshot

**Purpose.** The first screen after sign-in: the few numbers everyone asks
for, plus the way into every report.
**Audience / level.** Everyone who can sign in; each card respects the role
of its source report (hide a card the person cannot open).

## Layout
1. Greeting, search, favourites and recent reports.
2. Revenue card: won this month to date and FY to date, against the same
   period last year (from the revenue snapshot; money hover).
3. New contacts and leads card with origin tabs.
4. Optional: companies influenced headline, release notes ("what's new").

## New contacts and leads card
- **New leads** = CRM Leads object records by created date (business-day time
  zone), test leads out; or lead engine leads if there is no Leads object.
- **New contacts** = every contact by created date, nothing excluded (one
  count query per calendar month, reading the total only).
- Shows this month to date, last month (with change against the month before,
  both complete months) and FY to date; monthly chart; leads per 100 new
  contacts (a ratio, not a conversion rate: a lead can sit on an older
  contact); FY leads by region.
- **Origin tabs** from `ORIGIN_GROUPS` (`metrics/regions-and-channels.md`):
  All, Website, Events, Webinars, Inbound email, Others. Leads by lead origin,
  contacts by contact origin, the same values on both; Others for contacts =
  total less the named groups.

## Data sources
CRM (snapshot of the leads report and contact counts), revenue snapshot.
No live third-party call on page load.

## Edge cases
- Leads object newer than the FY start: earlier months show no leads, marked.
- Adding a new origin group to an existing snapshot: show "Not available"
  for that group until the next daily build rather than a wrong number.
- Hide a briefing panel rather than show stale or partial content.

## Acceptance
Totals per tab add up to All; FY figures match the leads object report.
