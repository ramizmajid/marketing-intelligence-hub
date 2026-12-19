-- 003 Security monitor
-- Required for: /admin/security, alerts, sign-in rate limit, revoke all sessions.
-- Service role only. Safe to re-run. Never store secrets in metadata.

create table if not exists public.security_events (
  id bigserial primary key,
  occurred_at timestamptz not null default now(),
  type text not null,
  severity text not null default 'info' check (severity in ('info', 'warning', 'critical')),
  user_id uuid,
  email text,
  ip text,
  country text,
  city text,
  user_agent text,
  route text,
  detail text,
  metadata jsonb not null default '{}'::jsonb
);
create index if not exists security_events_time_idx on public.security_events (occurred_at desc);
create index if not exists security_events_type_idx on public.security_events (type, occurred_at desc);
create index if not exists security_events_user_idx on public.security_events (user_id, occurred_at desc);
create index if not exists security_events_ip_idx on public.security_events (ip, occurred_at desc);

create table if not exists public.security_alerts (
  id bigserial primary key,
  created_at timestamptz not null default now(),
  rule text not null,
  severity text not null,
  subject text,
  summary text,
  dedupe_key text not null unique,
  notified_at timestamptz,
  acknowledged_by uuid,
  acknowledged_at timestamptz
);

create table if not exists public.security_settings (
  id int primary key default 1 check (id = 1),
  sessions_revoked_at timestamptz
);
insert into public.security_settings (id) values (1) on conflict do nothing;

alter table public.security_events enable row level security;
alter table public.security_alerts enable row level security;
alter table public.security_settings enable row level security;
