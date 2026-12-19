# Site speed

**Purpose.** Core Web Vitals for the pages that matter.
**Audience / level.** Web team; viewer.

## Filters
Dates, strategy (mobile, desktop), page group.

## KPIs
Share of pages good on all Core Web Vitals; median LCP, INP, CLS; performance
score median.

## Sections
Page table (page, sessions, LCP, INP, CLS, FCP, TTFB, status per metric,
last tested); trend per metric; top opportunities across pages.

## Definitions
Google thresholds (`connectors/site-speed.md`), stated on the page.

## Data
Daily cron tests a batch of the top N pages by sessions within the timeout,
rotating; stores every result in a daily table.

## Edge cases
Lab variance (use weekly medians); missing field data for low-traffic pages.

## Acceptance
A spot-tested page matches PageSpeed Insights within normal variance.
