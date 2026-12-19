# Periods and comparisons

## Fiscal year config

- `FISCAL_YEAR_START_MONTH` (default 4 = April). Label FY by the calendar year
  it ends in (FY27 = April 2026 to March 2027) or the convention the company
  uses; put it in config and the company profile.
- Fiscal quarters start at the FY start (Q1 = Apr to Jun with an April start).
- Offer FYs from the first year with real data; state why earlier years are
  hidden (for example a CRM migration stamped thousands of stage dates).

## Period presets

Today, yesterday, this/last week, this/last month, this/last fiscal quarter,
this/last FY, FY to date, last 7/30/90 days, last 12 months, custom. Never
past today (or the last day the source has data). Weeks Monday to Sunday by
default; a business week (for example Friday to Thursday for a weekly
management meeting) can be an **additional** granularity with its own keys,
never a redefinition of existing stored weeks.

## Comparisons

| Comparison | Rule |
|---|---|
| Previous period | Same number of days immediately before |
| Same period last year | Same calendar dates a year earlier (29 Feb becomes 28 Feb) |
| Previous month/quarter while current is running | Trim to the same number of days (1 to 15 Dec against 1 to 15 Nov) |
| Source lag | Cut both windows to the last day with data and print it |
| Before data starts | "Not available" (window ends before) or "Partial" with coverage date (window starts before) |

Trend grain: days up to about 62 days, weeks up to about 210, months beyond.

## Month to date, like for like

For a director pack or home page showing the current month:

- Window: 1st to yesterday (or to today on the 1st); label it "1 to 16 Dec".
- Compare with the same days of the previous month and of the same month last
  year, cut at a shorter month's last day; FY to date runs to the same day.
- Sources with only monthly totals (spend, hand-entered costs, monthly
  captures) show the month to date with **no comparison**: never a part month
  against a whole month.
- An uncompared figure never makes a headline or watch item.

## Pro-rated plan

When a plan is a total over a span (for example a revenue target from one
date to an order cut-off):

- Even pace = straight line from zero at the start to the target at the cut-off.
- The month's plan = target x plan days in the month / total plan days.
- Month to date plan = month's plan x plan days elapsed / plan days in month.
- Partial first and last months count their plan days only.
- Weekly need = what is left / weeks left (this week included).

```ts
export function proRatedMonthPlan(target: number, planStart: string, cutOff: string,
  monthStart: string, monthEnd: string, through: string): number {
  const total = daysBetween(planStart, cutOff);
  const inMonth = overlapDays(planStart, cutOff, monthStart, monthEnd);
  const elapsed = overlapDays(planStart, cutOff, monthStart, through);
  if (!total || !inMonth) return 0;
  return (target * inMonth / total) * (elapsed / inMonth);
}
```

## Headline and watch rules (deterministic)

- Headlines: each figure's change against the previous month (or same month
  last year when missing), ranked by relative change, at most five; skip when
  the earlier value is under a minimum base (for example 10 leads, 5 MQLs, a
  pipeline floor) or the change is within 2%.
- Watch: plan behind even pace, overdue plan actions, then figures moving the
  wrong way by 10% or more not already a headline. Spend has no wrong way.
- Describe rates in points.
