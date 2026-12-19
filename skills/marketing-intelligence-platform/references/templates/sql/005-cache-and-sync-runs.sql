-- 005 Snapshot cache and job runs
-- Required for: every daily snapshot and the /admin/system job health. Safe to re-run.

create table if not exists public.insights_cache (
  key text primary key,
  data jsonb not null,
  version int not null default 1,
  built_at timestamptz not null default now(),
  built_by text,
  warnings jsonb not null default '[]'::jsonb
);

create table if not exists public.sync_runs (
  id bigserial primary key,
  job text not null,
  started_at timestamptz not null default now(),
  finished_at timestamptz,
  status text check (status in ('running', 'ok', 'partial', 'error')) default 'running',
  rows int,
  error text,
  meta jsonb not null default '{}'::jsonb
);
create index if not exists sync_runs_job_idx on public.sync_runs (job, started_at desc);

alter table public.insights_cache enable row level security;
alter table public.sync_runs enable row level security;
