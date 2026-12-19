# Build plan

A phased checklist. Do one phase at a time. At the end of each phase run its
verification, update `RUNBOOK.md`, and report back: what was built, what was
verified, what is open, the next phase's first step.

Default stack: Next.js App Router + TypeScript, Supabase (Postgres + Auth),
Vercel with Vercel Cron, Tailwind + tokens, Vitest. Swap per
`docs/company-profile.md`.

---

## Phase 0. Intake and setup

- [ ] Run `intake-questionnaire.md`; write `docs/company-profile.md`.
- [ ] Create the repo: `npx create-next-app@latest` (TypeScript, App Router,
      Tailwind, ESLint, `@/` import alias).
- [ ] Add Vitest, a `type-check` script (`tsc --noEmit`), and `test` script.
- [ ] Create the database project (Supabase or Postgres).
- [ ] Create `.env.example` with every variable name grouped by category and
      no values (`architecture/env-and-migrations.md`). Add `.env.local` to
      `.gitignore`.
- [ ] Create `RUNBOOK.md` and `docs/METRICS.md` from
      `architecture/runbook-and-system-page.md` and `metrics/metrics-library.md`.
- [ ] Connect the repo to the host; first deploy of the empty app.

**Verify:** the empty app deploys; `npm run type-check`, `npm run lint`,
`npm test` all pass.

## Phase 1. Shell and auth

- [ ] Run migration `templates/sql/001-roles-and-profiles.sql` with the first
      admin email.
- [ ] Sign-in page against the auth provider; on success issue an HMAC-signed,
      HTTP-only session cookie (8 hours) (`architecture/auth-and-rbac.md`).
- [ ] `getCurrentProfile()` server helper; `requireRole()` and
      `accessDenied()` helpers.
- [ ] App shell: sidebar, header, search, favourites and recent (stored in
      `localStorage` with versioned keys, every read in try/catch).
- [ ] Report registry data file (`data/reports.json`) and navigation data
      (`data/navigation.json`); the sidebar renders from them.
- [ ] Embedded report viewer `app/report/[id]` with iframe timeout and health
      (`reports/embedded-bi-portal.md`).
- [ ] `/admin` users page: create, change role, reset password, deactivate,
      delete with typed-email confirmation; never yourself or the last active
      admin.
- [ ] Loading skeleton and error page for every route.

**Verify:** sign in as admin and as viewer; the viewer cannot open `/admin`
(server refuses, not only hidden); session expires after 8 hours; deleting
the last admin is refused.

## Phase 2. Admin and governance

- [ ] Migration `templates/sql/002-report-access-and-menus.sql`.
- [ ] `/admin/access`: minimum role per report (admin, editor, viewer,
      everyone, hidden), autosave (`architecture/report-access-and-menus.md`).
- [ ] `/admin/menu`: create, rename, reorder, delete menus and submenus, move
      reports, drag and drop plus keyboard buttons, autosave.
- [ ] Middleware/proxy enforces report access on pages and report APIs.
- [ ] Migration `templates/sql/003-security-events.sql`; security monitor
      (`architecture/security-monitoring.md`): sign-ins, refusals, downloads,
      user changes, alert rules, immediate alerts and a daily digest.
- [ ] Migration `templates/sql/004-activity-log.sql` for admin actions.
- [ ] `/admin/system`: migrations applied, integrations configured (names
      only), job health from the sync-runs table.

**Verify:** set a report to "editor and above" and confirm a viewer gets a
403 from its page and API, and the refusal appears on `/admin/security`.

## Phase 3. Data layer

- [ ] Migration `templates/sql/005-cache-and-sync-runs.sql` (cache table and
      sync-runs table).
- [ ] One server-only client per connector category in use
      (`connectors/connectors-overview.md` and the category file), each with
      timeout, retry with backoff, pacing, and typed rows.
- [ ] Snapshot helpers: `readSnapshot(key)`, `writeSnapshot(key, data,
      version)`, `serveSnapshot()` with staleness rules
      (`architecture/data-layer-and-snapshots.md`).
- [ ] Cron route pattern: accepts the cron bearer secret or a signed-in admin;
      records a sync-run row (started, finished, status, error, counts).
- [ ] Add each cron to the host schedule, daily or slower, staggered.
- [ ] System page shows the last run per job.

**Verify:** each connector writes one snapshot; the system page shows it with
age and row counts; a deliberately broken key shows an error row, not a crash.

## Phase 4. Metric contract

- [ ] `lib/metrics/definitions.ts`: registry with id, label, formula, source,
      grain, caveats; `/kpi/definitions` renders it.
- [ ] Lead engine (`metrics/lead-definition.md`): lead paths, exclusions,
      stage rules, `kwMatch`, dedupe; fixture tests.
- [ ] Regions (`metrics/regions-and-channels.md`): country to region map,
      whole-word, longest key first; tests.
- [ ] Channels and origin groups; tests.
- [ ] FX module and money hover data (`metrics/money-and-fx.md`); tests.
- [ ] Fiscal year and period helpers (`metrics/periods-and-comparisons.md`);
      tests for month to date, previous period, same period last year,
      pro-rated plan.
- [ ] Number formatting (`design/components.md`): compact from 10,000, exact
      on hover; tests.

**Verify:** `npx vitest run lib/metrics lib/fx lib/format lib/period` passes.

## Phase 5. First reports

Build in the order chosen at intake. Suggested: home snapshot, lead explorer,
web analytics, paid media. For each, follow the report file and the recipe in
`SKILL.md`.

**Verify per report:** totals reconcile with the source tool for one known
period within the stated caveats (write the reconciliation in the PR); limited
role sees no names, ids or CSV; Download menu exports every table with exact
figures.

## Phase 6. Revenue and pipeline

Revenue, marketing pipeline (uploads + missing-data finder), marketing ROI,
funnel quality, CRM Leads object funnel.

**Verify:** a non-home-currency deal shows the converted figure with the
original amount, currency and rate on hover; attribution caveats appear on
the page; comparisons before an object existed show "Not available".

## Phase 7. Channel reports

Search console, SEO authority, site speed, AI traffic and AI visibility,
LinkedIn organic, YouTube, business profile, email insights, events and
webinars.

**Verify:** break one source's key on a preview and confirm only that section
shows "Not available" with the reason.

## Phase 8. Leadership reports

Weekly performance, KPI dashboard, scorecards, brand and visibility, director
pack (with month to date), reverse pipeline / plan vs actual, lead
generation, companies influenced, website migration impact.

**Verify:** every figure on a leadership report links to the report it came
from and matches it for the same filters.

## Phase 9. Hardening

- [ ] Accessibility pass (keyboard, focus, contrast, chart summaries).
- [ ] Security review: no secrets client-side, every API route checks role,
      no personal data in URLs or logs, rate-limited sign-in.
- [ ] Runbook: architecture map, migrations, env inventory, cron schedule,
      failure playbook, rebuild from zero.
- [ ] Rebuild from zero on a scratch project using only the runbook.

**Verify:** a person who did not build it can rebuild it from the runbook.

## Phase 10. Ask the dashboard (optional)

Only after the core reports, the metric contract and report access are
stable, and only if the intake enabled it. Spec:
`architecture/ask-the-dashboard.md`.

- [ ] Tool registry: one read-only tool per report or metric family, typed
      inputs (period, region, compare), calling the reports' own fetchers
      and snapshots; start with the KPI summary, leads, web analytics and
      find-a-report tools.
- [ ] Access: tools offered and re-checked per role from the report access
      settings; limited role gets summaries only; refusals recorded.
- [ ] Provider adapter (default Anthropic Claude; any tool-calling provider),
      tool loop with a step limit, citation and honest-download checks.
- [ ] Streaming route with session check, feature flag, history trim and
      per-user rate limit; activity log entry per question.
- [ ] Panel: floating button, suggested questions, streaming, tool chips,
      Source links, downloads.
- [ ] Runbook: env vars, model, limits, budget, how to switch it off.

**Verify:** a viewer and an editor ask the same revenue question and only the
editor gets figures; ten golden questions match their reports for the same
period; a broken source gives "not available", not a guess.

---

## Working agreements for the AI

- Small pull requests, one report or one concern each.
- Pure logic in `lib/<area>/model.ts` with tests; I/O in `fetch.ts`.
- Never commit env values. Never paste keys into chat.
- When a number looks wrong, check the system page first, then the metric
  definition, then the source.
