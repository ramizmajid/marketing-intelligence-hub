# Design system

Bring your own brand. The platform applies it through two files only, so a
rebrand is a token change, not a hunt through components.

## Files

| File | Role |
|---|---|
| `app/styles/tokens.css` | The brand's tokens: colours, type scale, spacing, radii, shadows, motion. Copied from the company's design system; never hand-edit values in components |
| `app/styles/theme.css` | Applies tokens to report elements: header band, toolbar, controls, cards, KPI blocks, tables, badges, modals. An index that `@import`s parts in a fixed order (base, header, controls, cards, tables, modals, responsive, kpi, motion, dark, a11y). Add a rule to the part it belongs to, or a new part at the end |
| `app/styles/states.css` | Loading skeletons and error pages, imported once by the root layout |
| `lib/brand/palette.ts` | Chart colours from the tokens (categorical, sequential, status) |
| `tailwind.config` | Map Tailwind colour names (for example the grey scale) to the brand's neutrals so utilities stay on brand |

Every report layout imports tokens then theme **last**, puts the theme class
and font variables on its root, renders the tool navigation, and puts the logo
in the header band. A test lists every themed report and checks its layout
does this.

## Rules (adapt the values, keep the rules)

- One brand font family (load with the framework's font loader); tabular
  numbers in tables and KPIs.
- A quiet page background, white cards with hairline borders and a small
  radius, one strong header band with the logo (minimum width per brand
  guidelines).
- **One primary action colour**, used only for the single primary action on a
  view (for example Run report).
- **Status colours only for status**: green, amber, red, blue (information).
  Never use them as decoration.
- Restyle only: never drop a table, chart or figure to fit a look.
- Dark mode optional; if offered, tokens define both.
- Locale from intake (default en-GB): spelling, date format (16 Dec 2026),
  number separators, week start.
- Sentence case for headings, buttons and labels. Plain language. No emoji.
- Optional house style: no em or en dashes in UI, docs and commits (plain
  hyphens). Ask at intake.

## Layout of a report page

1. Header band: logo, report title, period pill, data age, Share/Download.
2. Tool navigation (sibling reports, Download menu).
3. Filter bar (one shared component).
4. KPI row (4 to 6 KPIs, compact numbers, trend chip).
5. "What the numbers say" compact list.
6. Sections: chart then table, each with a title, one-line description and
   footnote with source and caveats.
7. Footnotes: definitions link, sources, warnings, "Not available" reasons.

## Accessibility

- One global focus style, visible on every control.
- Contrast AA for text and essential graphics.
- Charts announce a label and a hidden data summary.
- Tables stack as cards below about 860 px (`data-label` per cell).
- Every route has a loading skeleton and an error page without a stack trace.
- Respect reduced motion.
