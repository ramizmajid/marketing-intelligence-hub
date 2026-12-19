-- 002 Report access settings and sidebar menu layout
-- Required for: /admin/access and /admin/menu saving. Until run, defaults apply.
-- Service role only. Safe to re-run.

create table if not exists public.dashboard_report_access (
  report_id text primary key,
  level text not null check (level in ('admin', 'editor', 'viewer', 'everyone', 'hidden')),
  updated_by uuid,
  updated_at timestamptz not null default now()
);

create table if not exists public.dashboard_menu_layout (
  id int primary key default 1 check (id = 1),
  layout jsonb not null,
  updated_by uuid,
  updated_at timestamptz not null default now()
);

alter table public.dashboard_report_access enable row level security;
alter table public.dashboard_menu_layout enable row level security;
-- No policies: only the service role (server) reads and writes.
