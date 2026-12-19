# Hosting and database/auth

## Hosting

Examples: Vercel (default), Netlify, Cloudflare, AWS. Details and cron
limits: `architecture/deployment-and-crons.md`.

| Need | What to check |
|---|---|
| Server rendering and API routes | Framework support |
| Scheduled jobs | Cron frequency allowed on the plan (some free plans: daily only, and a sub-daily schedule fails the deploy) |
| Long builds | Function timeout per plan; background or queue option |
| Geo headers | Country and city headers for the security monitor |
| Preview deployments | Per-branch previews for verification |
| Second-language functions | Whether Python (or other) functions run, and whether they run locally |

## Database and auth

Examples: Supabase (default: Postgres + Auth + Storage), Postgres with an auth
library (Auth.js, Clerk, Lucia), Firebase.

| Need | Notes |
|---|---|
| Profiles and roles | Table keyed by auth user id with role enum and active flag |
| Cache and history tables | jsonb columns; indexes on keys and dates |
| Private storage | Gzipped big snapshots with signed URLs |
| Row level security | On for every table; server uses a service role |
| Admin user management | Server-side admin API to create, update, delete auth users |

Gotchas:
- The service role key bypasses row level security: server-only, never in a
  public env var.
- Adding a value to a Postgres enum (for example a new role) needs its own
  migration and cannot run inside some transactions.
- Keep the auth provider's session separate from the app's signed cookie
  (see `architecture/auth-and-rbac.md`).
