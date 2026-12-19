# Data layer and snapshots

## Principles

- **Server-side fetchers only.** Each source has a server-only client
  (`import "server-only"`) reading keys from env.
- **Daily snapshots into a cache table.** Pages read the saved copy; nothing
  heavy runs on page load.
- **Refresh by role.** Editors or admins (per report) can rebuild with a
  Refresh button that calls the same builder as the cron.
- **Versioned.** Each snapshot stores a schema version. Bump it when the
  shape changes; readers rebuild or warn on an older version.
- **Fail soft.** A builder collects `warnings[]` per source and still saves.

## Tables (`templates/sql/005-cache-and-sync-runs.sql`)

`insights_cache`
| Column | Notes |
|---|---|
| `key` text primary key | e.g. `revenue_report`, `director_pack_v1_2026-11`, `lead_report:<start>:<end>:<tz>` |
| `data` jsonb | the snapshot (or a pointer to a storage object for big ones) |
| `version` int | schema version |
| `built_at` timestamptz | |
| `built_by` text | `cron` or user id |
| `warnings` jsonb | per-source warnings |

`sync_runs`
| Column | Notes |
|---|---|
| `id` bigserial | |
| `job` text | e.g. `revenue_snapshot` |
| `started_at`, `finished_at` | |
| `status` text | ok, partial, error |
| `rows` int, `error` text, `meta` jsonb | |

History tables for things that cannot be rebuilt later (weekly metrics,
daily page speed tests, follower counts, AI citation readings): keep the
readings, because many APIs only serve a rolling window (LinkedIn 365 days,
search console about 16 months).

## Snapshot helpers

```ts
// lib/snapshot/index.ts (sketch)
export async function serveSnapshot<T>(opts: {
  key: string; version: number; maxAgeMs: number;
  build: () => Promise<{ data: T; warnings: Warning[] }>;
  refresh?: boolean;            // editor/admin pressed Refresh
}) {
  const saved = await readSnapshot<T>(opts.key);
  const fresh = saved && saved.version === opts.version &&
    Date.now() - saved.builtAt < opts.maxAgeMs;
  if (fresh && !opts.refresh) return saved;
  const built = await opts.build();
  await writeSnapshot(opts.key, built, opts.version);
  return { ...built, builtAt: Date.now(), version: opts.version };
}
```

Staleness rules that work well:
- Daily reports: stale after a day **and** the local calendar day changed.
- Monthly packs: latest month stale after a day; older months after a week;
  month-to-date copies stale after 4 hours and whenever the "through" day
  differs from today.
- Rebuild-on-read only when the build is quick; otherwise show the stale copy
  with its age and a Refresh button.

## Cron routes

```ts
// app/api/cron/<job>/route.ts (sketch)
export async function GET(req: Request) {
  const ok = isCronBearer(req) || (await isAdmin());
  if (!ok) return NextResponse.json({ error: "Not allowed" }, accessDenied());
  const run = await startRun("<job>");
  try {
    const { warnings, rows } = await buildAndSave();
    await finishRun(run, warnings.length ? "partial" : "ok", rows, warnings);
    return NextResponse.json({ ok: true, rows, warnings });
  } catch (e) {
    await finishRun(run, "error", 0, [], String(e));
    return NextResponse.json({ ok: false }, { status: 500 });
  }
}
```

- Accept the host's cron bearer (`CRON_SECRET`) **or** a signed-in admin, so
  any job can be triggered by opening its URL.
- Order jobs so producers run before consumers (revenue before scorecards,
  leads before the director pack), with a few minutes between them.
- Keep each under the function timeout; split big crawls into batches that
  resume (store a cursor) or move to a queue worker.

## Crawling the CRM safely

- Search APIs cap results (HubSpot: 10,000 per search). Split by created-date
  windows and recurse into a window that hits the cap.
- Respect rate limits (HubSpot search about 4 requests per second): run
  sequentially with pacing, retry 429 with backoff and jitter.
- Use batch reads for associations and properties (100 per call).
- Read only the properties you need; list them in one place per report.
- Incremental sync (modified since last run) with a full refresh every N days
  catches deletions and merges.

## Big snapshots

Over a few MB, gzip the JSON into a private storage bucket and serve a
short-lived signed URL; the browser downloads and computes tabs from it.
Keep dated archives for comparisons.

## Provenance on the page

Every report shows "Data saved <time> (<age>)", the sources used, and any
warnings. A source that failed shows "Not available: <reason>".
