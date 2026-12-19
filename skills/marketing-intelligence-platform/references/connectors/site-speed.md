# Site speed

Examples: PageSpeed Insights API (lab plus field data), Chrome UX Report
(CrUX) API, a connector that wraps them.

## Used for

Site speed report; context on landing pages.

## Data it must supply

| Grain | Fields |
|---|---|
| Day x page x strategy (mobile, desktop) | performance score, LCP, INP, CLS, FCP, TTFB (lab), field percentiles where available, top opportunities |

## Rules

Use Google's Core Web Vitals thresholds at the 75th percentile, written in
one module so the page can state them:

| Metric | Good | Poor |
|---|---|---|
| LCP | up to 2.5 s | over 4 s |
| INP | up to 200 ms | over 500 ms |
| CLS | up to 0.1 | over 0.25 |
| FCP (diagnostic) | up to 1.8 s | over 3 s |
| TTFB (diagnostic) | up to 0.8 s | over 1.8 s |

## Connection and limits

API key server-side. Each test takes seconds; a daily cron tests a batch of
the top N pages (by sessions) that fits inside the function timeout, rotating
through the list across days. Store every result in a daily table.

## Gotchas

- Lab scores vary run to run; show medians over a week.
- Field data is missing for low-traffic pages; say "not enough real-user data".
