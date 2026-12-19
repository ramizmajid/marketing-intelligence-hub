# Runbook and system page

## RUNBOOK.md skeleton

Write it in phase 0 and update it every phase. A new owner should be able to
run, fix and rebuild the platform without asking anyone.

```markdown
# <Platform name> - operations runbook

- Owner: <role, not a personal email>
- Production: <set in hosting; do not commit internal URLs if the repo is public>
- Live wiring check: /admin/system (admin only). Start here when something looks wrong.
- How numbers are produced: docs/METRICS.md
- Metric contract: lib/metrics/definitions.ts, lib/metrics/contract.ts

## 1. Architecture in one page
| Layer | Where | Notes |

## 2. Database migrations
| # | File | Purpose | Required for |
(Order rules. What degrades until each is run.)

## 3. Environment variables
| Group | Variables | Powers |
(Redeploy after changes. Private key newline note. Rotation steps.)

## 4. Scheduled jobs
| Schedule (UTC) | Endpoint | Does | Proof it ran |
(All accept the cron bearer or a signed-in admin.)

## 5. Failure playbook
| Symptom | Likely cause | Fix |

## 6. Rebuild from zero
1. Create the hosting project from the repo.
2. Create the database; run migration 1 with the first admin email, then the rest.
3. Add env vars for production and preview.
4. Create the first admin in the auth provider; sign in; use /admin for the rest.
5. Deploy; confirm /admin/system shows migrations and integrations.
6. Trigger each cron once to seed snapshots.
7. Confirm the crons are listed in the host's cron settings.

## 7. Local development
## 8. Conventions
```

### Failure playbook rows worth starting with

| Symptom | Likely cause | Fix |
|---|---|---|
| Report empty or "session required" | Session expired | Reload and sign in |
| Integration says configured but data is stale | Configured only means the variable is present | Check job health on the system page for the real error |
| Email alerts not arriving | Env not set, not redeployed, or sender domain unverified | Set, verify domain, redeploy |
| CRM 429 "secondly limit" | Too many parallel searches | Sequential with pacing |
| Funnel stage dates empty | Wrong stage-date property names | Probe the CRM; in HubSpot use `hs_v2_date_entered_*` |
| Ad platform 400 errors, intermittent | API version being retired | Bump the version in one helper module every client reads |
| "Unrecognized field" after a version bump | Field removed in the new version | Probe fields; wrap optional queries |
| Private key decoder error | Broken newlines in the key | Re-paste with real newlines or literal `\n` |
| Deployment fails after adding a cron | Sub-daily schedule on a plan that forbids it | Make it daily |
| UI change not visible | Cached CSS in an iframe | Hard refresh |
| Python (or other second-language) functions fail locally | Dev server does not run them | Test on a preview deployment |

## /admin/system page

Admin only. Four sections:

1. **Migrations**: for each entry in `MIGRATIONS` (file, table or column to
   probe), applied yes/no.
2. **Integrations**: for each env group, configured yes/no (presence only,
   never values), plus a link to the job that proves it works.
3. **Scheduled jobs**: last run, status, rows, error, age; red when older
   than its cadence plus a margin.
4. **Metrics consistency**: recompute a few canonical figures live (for
   example last full week's leads) and compare with the cached copies; flag
   anything more than 2% apart.

This page is the first stop for every "this number looks wrong" question.
