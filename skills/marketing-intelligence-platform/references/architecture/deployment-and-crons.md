# Deployment and crons

## Shipping

- Branch, pull request, squash merge to the main branch; the host deploys
  main to production automatically and every branch to a preview.
- Run type-check, lint and tests before merging (CI or locally).
- Verify host-only parts (second-language functions, cron behaviour, geo
  headers) on the preview deployment, not locally.

## Cron limits by host (check the current plan before you rely on this)

| Host | Scheduler | Watch out for |
|---|---|---|
| Vercel | `crons` in `vercel.json` | On the free (Hobby) plan crons are limited to once a day, and a sub-daily schedule can fail the whole deployment. Timing within the hour is approximate. Function duration limits apply per plan |
| Netlify | Scheduled functions | Short execution limit; use background functions for long builds |
| Cloudflare | Cron Triggers on Workers | CPU time limits; heavy crawls belong in a queue or Durable Object |
| AWS | EventBridge + Lambda | 15 minute max; set memory for JSON-heavy builds |
| Any | External scheduler (GitHub Actions, cron-job.org) calling the cron URL with the bearer | Keep the secret in the scheduler's secret store |

## Schedule design

- **Daily or slower by default**; weekly or monthly for heavy or slow-moving
  sources (audits of authority, archives).
- Run early morning in the business time zone so the day's reports are ready.
- Stagger jobs 5 to 15 minutes apart; producers before consumers.
- Write the schedule in UTC and say so; note daylight saving shifts.
- Every job writes a `sync_runs` row; the system page turns red when a job is
  older than its cadence plus a margin.
- Document every job in the runbook: schedule, endpoint, what it does, proof
  it ran (table or cache key).

## Example `vercel.json`

```json
{
  "functions": { "app/api/cron/**/route.ts": { "maxDuration": 300 } },
  "crons": [
    { "path": "/api/cron/connector-sync", "schedule": "30 3 * * *" },
    { "path": "/api/cron/revenue", "schedule": "50 4 * * *" },
    { "path": "/api/cron/leads", "schedule": "10 5 * * *" },
    { "path": "/api/cron/scorecards", "schedule": "5 6 * * *" },
    { "path": "/api/cron/security-digest", "schedule": "40 7 * * *" },
    { "path": "/api/cron/weekly-digest", "schedule": "0 7 * * 1" }
  ]
}
```

(`maxDuration` above the plan's limit is capped or rejected; check.)

## Environments

- Production and preview share variable names; preview may point at the same
  read-only sources. Writes from preview (uploads, notes) should go to a
  separate database or be disabled.
- The internal app should not be indexed: robots disallow all, noindex
  header and meta tag.
