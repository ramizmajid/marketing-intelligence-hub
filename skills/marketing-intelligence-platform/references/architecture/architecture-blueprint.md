# Architecture blueprint

## The shape

```
Browser (signed-in user)
   |
   v
Proxy / middleware  -- session signature check, report access, bot watch, request tagging
   |
   +--> Portal shell (sidebar, header, search, favourites, recent, home)
   |       +--> Embedded BI viewer (iframe from data/reports.json)
   |       +--> Native report pages (app/<report>/)
   |
   +--> API routes (app/api/<report>/...)  -- role check, read snapshot, compute, respond
   |
   +--> Cron routes (app/api/cron/<job>)   -- bearer secret or admin; build snapshots
            |
            v
     Connector clients (lib/<source>/)  -- server-only, keys from env
            |
            v
     Postgres: cache table, sync runs, history tables, auth profiles, security events
```

Three kinds of surface share one shell:

1. **Portal entries**: embedded BI reports listed in `data/reports.json`
   (id, title, group, icon, url, type, access, status, last updated, tags,
   description, notes, aliases). Never hard-code report URLs in components.
2. **Native reports**: one folder per report, pure logic in `lib/<report>/`.
3. **Admin pages**: users, report access, menus, uploaded data, system,
   security.

## Folder layout (Next.js default)

```
app/
  layout.tsx                 shell, global a11y and loading styles
  page.tsx                   home
  auth/                      sign-in
  report/[id]/               embedded report viewer
  <report>/                  page.tsx, layout.tsx, loading.tsx, components/
  admin/                     users, access, menu, pipeline-data, system, security
  api/
    auth/                    login, logout
    <report>/                read APIs
    cron/<job>/              scheduled builders
    admin/                   admin APIs
lib/
  <report>/                  model.ts (pure), fetch.ts (I/O), snapshot.ts
  <source>/                  connector clients (crm, connector, ga4, gsc, ...)
  metrics/                   definitions.ts, contract.ts
  access/                    registry, server checks, menu edits
  security/                  rules, store, notifications, bots
  fx/ format/ period/ spend/ filters/ brand/
components/
  layout/ reports/ charts/ admin/ ui/ brand/ home/
data/
  reports.json navigation.json release-notes.json
supabase/ (or migrations/)   numbered .sql files
docs/
  company-profile.md METRICS.md
RUNBOOK.md
proxy.ts (or middleware.ts)
vercel.json (or the host's cron file)
```

## Request flow for a native report

1. Page layout calls `getCurrentProfile()`; if no session, redirect to sign-in.
2. Layout calls `canViewReport(role, reportId)`; if refused, render the
   access-denied page and record the refusal.
3. Page renders the filter bar and a skeleton, then calls its read API.
4. Read API repeats the role check, reads the snapshot (`serveSnapshot`),
   applies limited-role stripping, returns JSON.
5. The browser filters further on the client (run once, filter many).
6. Refresh (editor or admin) calls the same builder as the cron with
   `refresh=1`, which rewrites the snapshot.

## Alternatives per layer

| Layer | Default | Alternatives and notes |
|---|---|---|
| Framework | Next.js App Router | Remix or SvelteKit: keep the same lib/ split; replace layouts with loaders |
| Database | Supabase Postgres | Neon, RDS, Cloud SQL: same SQL files; use a service account for server writes |
| Auth | Supabase Auth + signed cookie | Auth.js, Clerk, Lucia, Firebase Auth: keep your own signed session cookie and profile table for roles |
| Hosting | Vercel | Netlify (scheduled functions), Cloudflare (Workers + Cron Triggers, mind CPU limits), AWS (Lambda + EventBridge) |
| Heavy jobs | Serverless function with long timeout | A queue worker (Inngest, Trigger.dev, Cloud Run jobs) when builds exceed the timeout |
| Storage for big snapshots | Postgres jsonb, or a private storage bucket with gzipped JSON and signed URLs | S3/R2 |
| Second language engine | Optional (for example a Python lead engine) | Prefer one language; if two, share fixtures |

## Design principles

- **Pure core, thin I/O.** All arithmetic and classification is pure and
  tested; fetchers only fetch.
- **One builder per snapshot**, called by the cron and by Refresh.
- **Snapshots are versioned.** Bump the version when the shape changes; a
  reader that finds an older version rebuilds or warns.
- **Each source fails on its own.** Builders collect warnings per source.
- **Reports reuse each other's saved data** instead of re-fetching (for
  example scorecards read the ROI and revenue snapshots). Order the crons so
  producers run before consumers.
- **Leadership reports define no metric of their own**; they read the source
  report's saved copy and link back to it.
