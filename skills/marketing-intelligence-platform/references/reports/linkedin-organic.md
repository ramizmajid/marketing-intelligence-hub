# LinkedIn organic

**Purpose.** Company page reach, engagement and follower growth.
**Audience / level.** Social team; viewer.

## Filters
Dates (clamped to about 365 days; say when raised), region where the source
has it.

## KPIs
Impressions, engagements, engagement rate (engagements / impressions), clicks,
click rate, new followers, follower total, page views.

## Sections
Trend; post table; follower demographics (current snapshot, labelled);
page-view demographics and geography (lifetime, labelled); paid audience
reached (from ads data, labelled as people ads reached, not followers).

## Data sources
LinkedIn via connector or native API; daily rows stored so history grows past
365 days.

## Edge cases
Demographic splits only daily for about six months: query month by month and
store; lifetime breakdowns ignore dates; total repeated on every breakdown
row; discard stored runs that hold all-zero figures from before a clamp fix.

## Acceptance
Impressions for a recent month equal the LinkedIn page analytics UI.
