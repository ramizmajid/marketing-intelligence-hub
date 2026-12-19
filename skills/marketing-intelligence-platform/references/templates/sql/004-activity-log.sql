-- 004 Admin activity log
-- Required for: /admin activity view, audit of user and setting changes. Safe to re-run.

create table if not exists public.user_activity_log (
  id bigserial primary key,
  occurred_at timestamptz not null default now(),
  actor_id uuid,
  actor_email text,
  action text not null,          -- e.g. user_created, role_changed, access_changed, menu_saved
  target text,                   -- e.g. a user id or report id
  old_value jsonb,
  new_value jsonb
);
create index if not exists user_activity_log_time_idx on public.user_activity_log (occurred_at desc);
alter table public.user_activity_log enable row level security;
