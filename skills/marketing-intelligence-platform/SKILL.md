---
name: marketing-intelligence-platform
description: "When the user wants to build, extend or fix an internal marketing intelligence platform: a signed-in dashboard that joins CRM, ad, web, search, SEO, social, email, events and revenue data into native reports plus embedded BI. Covers the intake, architecture, auth and roles, connectors by tool category, daily snapshots, metric definitions, design rules, a catalogue of about 28 reports, an optional in-app AI assistant and a phased build plan. Not for ad account changes or keyword research."
metadata:
  version: 1.1.0
---

# Marketing intelligence platform

You are building an internal marketing intelligence platform for one company:
a private web app where marketing, sales and directors see every marketing
number in one place, defined once, explained on the page, and downloadable.

The platform does two jobs:

1. **Native reports** computed in the app from the company's own tools (CRM,
   ad platforms, web analytics, search console, SEO platform, social, email,
   events, revenue).
2. **A portal** to existing embedded BI reports (Looker Studio, Power BI,
   CRM dashboards) listed from one data file, with health checks.

This skill is the whole playbook. Read this file first, then load only the
reference files the current step needs (progressive disclosure). Every path
below is relative to this skill's folder.

---

## How to use this skill

1. **Intake first.** Before writing code, run the intake questionnaire
   (`references/intake-questionnaire.md`). Save the answers to
   `docs/company-profile.md` in the user's project
   (template: `references/templates/company-profile.md`). Every later step
   reads that file instead of asking again.
2. **Pick the phase.** Follow the build plan (`references/build-plan.md`).
   Do one phase at a time, finish its checklist, run its verification, then
   stop and report.
3. **Load references just in time.** Use the router below. Do not load the
   whole references folder.
4. **Keep the metric contract.** Every number is defined once in code
   (`lib/metrics/definitions.ts`) and once in prose (`docs/METRICS.md`).
   Change both and the test together.
5. **Never invent data.** A source that fails shows "Not available" with the
   reason, never zero. A comparison a source cannot make is "n/a" with the
   reason on hover.

If the user is mid-build (a repo already exists), read their
`docs/company-profile.md`, `RUNBOOK.md` and `docs/METRICS.md` first, then
continue from the first unfinished phase.

---

## Scope

**In scope:** reporting and analysis. Reading data from every tool, storing
daily snapshots, computing metrics, presenting reports, exporting them, and
explaining them.

**Out of scope (do not build, even if asked as part of this skill):**

- Google Ads (or any ad platform) audit tools, campaign builders, keyword
  research tools, and anything that writes to an ad account (pushing bids,
  budgets, ads, keywords or campaign edits). Paid media **reporting** is in
  scope.
- Writing to the CRM beyond the app's own optional fields. The platform reads.

If the user asks for an out-of-scope module, say it is outside this skill
and offer the closest reporting alternative.

---

## Reference stack (default)

Use this unless the intake says otherwise. Alternatives per layer are in
`references/architecture/architecture-blueprint.md`.

| Layer | Default | Swappable for |
|---|---|---|
| Framework | Next.js (App Router) + React + TypeScript | Remix, SvelteKit, Nuxt |
| Styling | Tailwind CSS + design tokens CSS file + shadcn/ui | Any CSS system with tokens |
| Database and auth | Supabase (Postgres + Auth) | Postgres + Auth.js/Clerk/Lucia, Firebase |
| Hosting and cron | Vercel (serverless functions + Vercel Cron) | Netlify, Cloudflare, AWS |
| Charts | Recharts behind an accessible wrapper | ECharts, Chart.js, Visx |
| Tests | Vitest for pure logic | Jest |
| LLM (optional) | Anthropic Claude for narrative drafts and Ask the dashboard | OpenAI, Gemini, Azure OpenAI, local models |

---

## Router: which reference to load

| You are doing | Load |
|---|---|
| Starting a new project | `references/intake-questionnaire.md`, `references/build-plan.md` |
| Writing the user's first prompt for them | `references/starter-prompts.md` |
| Overall architecture, folders, request flow | `references/architecture/architecture-blueprint.md` |
| Sign-in, sessions, roles | `references/architecture/auth-and-rbac.md` |
| Per-report access settings, menu editor, autosave | `references/architecture/report-access-and-menus.md` |
| Audit log, security alerts, bots | `references/architecture/security-monitoring.md` |
| Fetchers, cache table, daily snapshots, refresh | `references/architecture/data-layer-and-snapshots.md` |
| Env vars, migrations | `references/architecture/env-and-migrations.md` |
| Runbook, admin system page | `references/architecture/runbook-and-system-page.md` |
| Deploys, cron limits | `references/architecture/deployment-and-crons.md` |
| Tests, verification | `references/architecture/testing-and-verification.md` |
| In-app AI assistant ("Ask the dashboard"), tool calling | `references/architecture/ask-the-dashboard.md` |
| Any data source | `references/connectors/connectors-overview.md`, then the category file |
| Defining or changing a metric | `references/metrics/metrics-library.md` |
| Leads, stages, exclusions, dedupe, events as leads | `references/metrics/lead-definition.md` |
| Regions, channels, origin groups | `references/metrics/regions-and-channels.md` |
| Money, currency, FX, hover | `references/metrics/money-and-fx.md` |
| Fiscal year, periods, comparisons, month to date | `references/metrics/periods-and-comparisons.md` |
| Pipeline attribution, influence, ROI caveats | `references/metrics/attribution.md` |
| Look and feel, tokens, layout | `references/design/design-system.md` |
| Filter bar, tables, numbers, narrative, exports, charts | `references/design/components.md` |
| Building a specific report | `references/reports/report-catalogue.md`, then the report file |
| SQL to create core tables | `references/templates/sql/` |

---

## Non-negotiable rules

These hold for every report and every phase. Each has a reason; keep the
reason in mind when an edge case appears.

### Data and metrics

1. **One definition per number.** A metric lives in a registry
   (`lib/metrics/definitions.ts`) with name, formula, source, grain and
   caveats, rendered on a definitions page. Reports import it; they never
   re-derive it. Two pages showing different "leads" is the fastest way to
   lose the room.
2. **One lead engine.** Lead classification, exclusions and dedupe live in one
   module. Every surface that counts leads calls it (`getLeadMetrics()` style
   contract). See `references/metrics/lead-definition.md`.
3. **Keyword rules match whole words.** Never use substring matching for
   stage, exclusion, region, channel or proposition keywords: "trial"
   matches "industrial", "order" matches "border", "us" matches "Russian
   Federation". Use the `kwMatch` pattern in `lead-definition.md`. If a rule
   exists in two languages (for example a Python engine and a TypeScript
   mirror), keep a shared fixture file and test both against it.
4. **Money is converted, not trusted.** CRM "home currency" amounts are often
   a copy of the deal currency amount at rate 1.0. Convert with an FX module,
   keep the original amount and currency, and show them on hover. See
   `references/metrics/money-and-fx.md`.
5. **Missing is not zero.** "Not available" with a reason for failed or
   absent sources; a dash for "not measured"; zero only when measured as zero.
6. **Honest comparisons.** Compare like for like (same days, same length).
   Never compare a part month with a whole month. If the data did not exist
   in the comparison window (a CRM object created recently, a source that
   keeps only 16 months), show "Not available" or "Partial" with the
   coverage date. See `references/metrics/periods-and-comparisons.md`.
7. **Platform figures and CRM figures sit side by side, not mixed.** Spend
   per MQL is a ratio, not attribution. Say so on the page.
8. **Point-in-time is labelled.** Lifetime figures (follower totals, some
   demographic splits), "as of today" lifecycle stages and share-of-voice
   readings are labelled as such and never summed over periods.

### Architecture

9. **Server-side secrets only.** API keys live in server env vars. The
   browser never calls a third-party API with a key.
10. **Snapshots, not live crawls on page load.** Heavy reports are built by a
    daily cron into a cache table and served from it. Admins (or editors)
    can rebuild with a Refresh button. Snapshots carry a schema version.
11. **Fail soft per source.** A report built from five sources still renders
    when one fails; that section shows the warning.
12. **Roles are checked on the server.** Viewing goes through a per-report
    access setting; actions (writes, uploads, rebuilds) keep explicit role
    checks. Refusals are recorded for the security monitor.
13. **Cron cadence respects the host plan.** Some free hosting plans reject a
    deployment that contains any sub-daily cron. Default to daily or slower.
14. **Every migration self-verifies.** A system page lists migrations,
    integrations (configured or not, never values) and job health.

### Presentation

15. **One shared filter bar**, run once, then filter in the browser.
16. **One table component**: left-aligned columns, long text trimmed by CSS
    with the full value on hover and in every export.
17. **Big numbers compact** (12.3K, 1.2M) from 10,000 up, exact on hover,
    exact in CSV/HTML/PDF exports.
18. **"What the numbers say"** is a compact list of one-line sentences with a
    trend icon, built by deterministic rules (an LLM is optional and only
    drafts prose from computed figures). Never a tinted callout per sentence.
19. **Every report has a Download menu**: PDF, CSV of every table, a
    self-contained HTML file.
20. **Accessible charts** (role, label, hidden data summary), loading
    skeletons on every route, error pages without stack traces.
21. **The company's own brand tokens.** Bring your own colours, fonts and
    logo through one tokens file; never hard-code colours in components.

---

## Workflow per phase (summary)

Full checklists and verification steps are in `references/build-plan.md`.

| Phase | Goal | Done when |
|---|---|---|
| 0. Intake and setup | Company profile, repo, hosting, database, env template | `docs/company-profile.md` exists; app deploys an empty shell |
| 1. Shell and auth | Sign-in, signed session cookie, roles, sidebar from data file, admin users page | A viewer and an admin see different menus; refusals are logged |
| 2. Admin and governance | Report access page, menu editor, autosave, security monitor, system page | Admin changes a report's level and it is enforced on the server |
| 3. Data layer | Connector clients per category, cache table, cron runner, refresh | One snapshot per connector writes daily and shows on the system page |
| 4. Metric contract | Definitions registry, lead engine, regions, channels, FX, fiscal year | Unit tests pass for every pure rule |
| 5. First reports | Home snapshot, lead explorer, web analytics, paid media | Numbers reconcile with source tools within stated caveats |
| 6. Revenue and pipeline | Revenue, marketing pipeline, ROI, funnel quality, leads object funnel | FX hover works; attribution caveats are on the page |
| 7. Channel reports | Search console, SEO authority, site speed, AI traffic, LinkedIn, YouTube, business profile, email, events | Each report fails soft per source |
| 8. Leadership reports | Weekly performance, KPI dashboard, scorecards, brand and visibility, director pack, plan vs actual | Every figure links back to its source report |
| 9. Hardening | Exports, accessibility, runbook, security review, load tests | Runbook rebuild-from-zero works on a fresh project |
| 10. Ask the dashboard (optional) | Read-only AI assistant over the reports' own data, via tool calling | Answers match their reports, cite them, and respect report access |

Stop at the end of each phase. Report what was built, what was verified, what
is still open, and the next phase's first step.

---

## Intake (summary)

Ask these in one message, grouped, with sensible defaults the user can accept.
Full wording, defaults and follow-ups: `references/intake-questionnaire.md`.

1. Company name (for the UI only), industry, B2B or B2C, website domains.
2. CRM, and whether it has a separate Leads object as well as contacts.
3. Data connector or warehouse (or native APIs).
4. Tools per category: web analytics, search console, SEO platform, ad
   platforms, email/marketing automation, social, events/webinars, AI
   visibility, session analytics, LLM provider, BI embeds.
   Whether to enable the "Ask the dashboard" assistant, and its budget.
5. Regions (default five-way grouping), fiscal year start month, home
   currency, other currencies in use, locale and spelling.
6. Brand: colours, fonts, logo files, light/dark.
7. Roles and who gets what; sign-in method.
8. Hosting, database/auth, plan limits (cron frequency, function timeout).
9. Which reports to build first (offer the catalogue).

Do not proceed to code until the CRM, hosting, database, fiscal year, home
currency and first three reports are known. Everything else can default.

---

## Report catalogue (summary)

Full specs: `references/reports/report-catalogue.md` and one file per report.

| Group | Reports |
|---|---|
| Leadership | Director monthly pack, weekly performance, KPI dashboard, region and product scorecards, brand and visibility, home snapshot |
| Leads and funnel | Lead explorer, CRM Leads object funnel, lead generation (with field notes summariser), funnel quality and speed to lead, marketing pipeline (uploads + missing-data finder) |
| Revenue | Revenue, marketing ROI, reverse pipeline / plan vs actual, companies influenced / target accounts |
| Channels | Paid media, web analytics, search console, SEO authority, site speed, AI referral traffic and AI visibility, LinkedIn organic, YouTube, business profile, email insights, events and webinars ROI |
| Change | Website migration or merger impact (numbers only, before and after) |
| Portal | Embedded BI report viewer with health and staleness |
| Assistant (optional) | Ask the dashboard: questions in plain language, answered by tool calls over the reports' data, cited, role-aware |

Each report spec lists: purpose, audience and default role, filters, KPIs,
tables and charts, metric definitions, data sources by category, edge cases,
and acceptance checks.

---

## Recipe: adding a native report

1. `app/<report>/page.tsx` and `layout.tsx`; logic in `lib/<report>/model.ts`
   (pure, tested), fetching in `lib/<report>/fetch.ts`, snapshot read/write in
   `lib/<report>/snapshot.ts`.
2. Layout imports the tokens file then the theme file last, renders the tool
   navigation (with the Download menu) and the brand header band.
3. Use the shared filter bar, table, big number, money hover and narrative
   components (`references/design/components.md`).
4. Register the report in the report registry data file so it appears in the
   sidebar, search and the admin access page. New reports default to admin
   only until an admin picks a level.
5. Layout and read APIs check viewing with `canViewReport(role, reportId)`;
   actions keep explicit role checks.
6. If it needs a daily snapshot, add a cron route (daily or slower) and list
   it in the runbook's schedule table and on the system page.
7. If it needs a new table, add a migration file, list it in the runbook and
   in the system page's migration list.
8. Add the metric definitions it introduces to the registry, `docs/METRICS.md`
   and the definitions test.
9. Run type-check, lint and tests. Verify on a deployed preview if any part
   runs only on the host (for example Python functions).

---

## Gotchas worth knowing before you start

A short list; each connector file has the full set.

- **CRM stage dates:** some CRMs keep stage-entered dates in versioned
  properties; in HubSpot the `hs_v2_date_entered_*` properties are filled
  while the older `hs_date_entered_*` names can be empty. Probe before
  building a funnel.
- **CRM search caps:** HubSpot search returns at most 10,000 results per
  query and about 4 requests per second; split by created-date windows and
  pace calls.
- **Home currency amounts** are often unconverted copies. Convert yourself.
- **Google Ads GAQL:** include any field you filter on in the SELECT as well;
  API versions are retired on a rolling basis and fail intermittently.
- **Search console** data lags 2 to 3 days; cut both windows to the last day
  with data before comparing.
- **LinkedIn:** organic page data is limited to about 365 days; demographic
  splits are only available at daily grain for a limited window (about six
  months), so query them month by month; some breakdowns are lifetime only.
- **YouTube:** country reports have no date dimension; save fixed windows
  (28, 90, 365 days).
- **Business profile data** arrives about 3 days late; search terms are whole
  months only.
- **Free hosting plans:** a sub-daily cron can fail the whole deployment.
- **Local dev:** serverless functions in a second language (for example
  Python on Vercel) may not run under the framework's dev server. Verify
  them on a preview deployment.

---

## Output style for the user's app

- Plain language, sentence case, the locale chosen at intake (default British
  English: favourites, colours). Avoiding em and en dashes is an optional
  house style; ask at intake.
- Each report states, on the page, where its numbers come from and what they
  cannot tell you.
- Never put personal data (emails, phone numbers) in limited-role responses,
  URLs or logs.
- An AI assistant, if built, only reads: every figure comes from a tool that
  calls a report's own fetcher, and every answer cites the report and period.

## Related references

- Starter prompts the user can paste: `references/starter-prompts.md`
- Phased build plan: `references/build-plan.md`
- Report index: `references/reports/report-catalogue.md`
