# Shared components

Build these once in phase 1 to 4 and use them in every report. A report that
builds its own filter bar or table is a defect.

## FilterBar (`components/reports/FilterBar.tsx`)

- Parts: `FilterField`, `DateRange` (presets plus custom, capped at today),
  `MultiSelect` (none ticked = all), `RunReportButton` (the one primary
  action), `RefreshButton` (role-gated rebuild).
- **Run once, then filter on the client** (`lib/filters/client-filter.ts`):
  the server returns the period's data; region, product, channel and search
  filters apply in the browser instantly.
- Filters that a card or section cannot honour are named on that card ("not
  filtered by region: the source has no region").
- Selections persist in the URL (shareable) and optionally in `localStorage`
  (versioned key, try/catch).

## DataTable

- Sort, paginate, column visibility, CSV export of **every** row (register the
  full dataset with the export registry, not only the visible page).
- **Columns left-aligned**, numbers included (consistent scanning; tabular
  figures).
- **Long text trimmed by CSS**, never in data: budget 40 characters, 48 for
  name columns (deal, campaign, title); class `cell-trim` with the full text in
  `title` and `data-full` for keyboard focus. Exports keep every character.
- Numeric cells use the big number rule below.
- Empty state says why ("no deals closed in this period").
- `data-label` on cells so the table stacks as cards on narrow screens.

```ts
export const TRIM_TEXT_CH = 40, TRIM_NAME_CH = 48;
const NAME_COL = /^(name|deal|deal name|opportunity|campaign|title)$/i;
export const trimBudget = (key: string, label: string) =>
  NAME_COL.test(key) || NAME_COL.test(label) ? TRIM_NAME_CH : TRIM_TEXT_CH;
```

## Big numbers (`lib/format/number.ts`, `components/reports/BigNumber.tsx`)

- Below 10,000: shown in full (9,999).
- From 10,000: compact with capital K, M, B: 10K, 12.3K, 456K, 1.2M.
- One decimal while the scaled figure is under 100, none from 100; drop a
  trailing ".0"; rounding that reaches the next unit moves up (999,999 is 1M).
- Negatives keep the sign before the currency symbol.
- **Exact figure on hover** (title) and in a `data-exact` attribute; CSV, HTML
  and PDF exports read `data-exact`, so exports are always exact.
- KPI blocks, animated numbers, table numeric cells, bar lists, money hover
  and chart tooltips all use it.

```ts
export const BIG = 10_000;
const UNITS = [{ s: 1e9, u: "B" }, { s: 1e6, u: "M" }, { s: 1e3, u: "K" }];
const scaled = (a: number, size: number) => {
  const x = a / size;
  return x < 100 ? Math.round(x * 10) / 10 : Math.round(x);
};
export function compactNumber(n: number, prefix = ""): string {
  const a = Math.abs(n), sign = n < 0 ? "-" : "";
  if (a < BIG) return sign + prefix + Math.round(a).toLocaleString("en-GB");
  let i = a >= 1e9 ? 0 : a >= 1e6 ? 1 : 2;
  let r = scaled(a, UNITS[i].s);
  if (r >= 1000 && i > 0) { i -= 1; r = scaled(a, UNITS[i].s); } // 999,999 -> 1M
  return sign + prefix + String(r).replace(/\.0$/, "") + UNITS[i].u;
}
```
(Test 9,999, 10,000, 12,345, 99,950, 999,999, 1,234,567 and negatives.)

## MoneyHover

Wraps a home-currency figure built from foreign-currency deals; hover shows
original amount, currency, rate (one deal) or the top currencies (a total).
See `metrics/money-and-fx.md`.

## NarrativeList ("What the numbers say")

- A compact list of one-line sentences, each with a trend icon (up, down,
  flat, warning), optional "Watch" card for items needing action.
- Sentences are built by **deterministic rules** in the report's model from
  computed figures: change against comparison, rank, biggest mover, share,
  best month. Skip figures that are not available.
- Never one tinted callout box per sentence.
- An LLM may draft longer commentary separately (see `connectors/llm-narratives.md`).

## Download menu (`ExportMenu`, rendered by the tool navigation)

Every native report offers:
- **PDF**: print stylesheet (`report-print.css`), page breaks between
  sections, header with period and data age.
- **CSV**: one file per table (zip or menu), every row, exact numbers.
- **HTML**: a self-contained file (inline CSS, data baked in) that opens offline.

Every download is recorded for the security monitor.

## Charts

- Import the responsive container from a wrapper
  (`components/charts/AccessibleResponsiveContainer`), never straight from
  the chart library: it adds `role="img"`, an aria label and a hidden text
  summary of the data (`lib/a11y/chartSummary.ts`).
- Colours from the palette; status colours only for status.
- Tooltips use the big number rule.
- Annotations (dated markers for launches, migrations) from a shared table.

## Other shell pieces

- `ToolNav`: sibling reports and the Download menu.
- `ReportSkeleton`: loading state for every route.
- Error boundary page: plain message, retry, no stack trace.
- `SaveStatus` for autosaving admin pages.
- `MarkedLabel` / channel tags: consistent icon and colour per channel,
  source, content type and region wherever they are named.
- `CompanyLogo` / `CompanyName`: logo from domain with a text fallback.
