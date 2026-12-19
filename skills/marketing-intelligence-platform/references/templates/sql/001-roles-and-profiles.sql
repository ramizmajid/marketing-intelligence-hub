-- 001 Roles and profiles
-- Purpose: dashboard roles and one profile per auth user.
-- Required for: sign-in. Run first. Safe to re-run.
-- Replace admin@example.com with the first admin's email before running.

do $$ begin
  create type dashboard_role as enum ('limited', 'viewer', 'editor', 'admin');
exception when duplicate_object then null; end $$;

create table if not exists public.dashboard_profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  email text not null unique,
  full_name text,
  role dashboard_role not null default 'viewer',
  active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.dashboard_profiles enable row level security;

-- Users may read their own profile; all writes go through the server (service role).
drop policy if exists "read own profile" on public.dashboard_profiles;
create policy "read own profile" on public.dashboard_profiles
  for select using (auth.uid() = id);

-- Seed the first admin once their auth user exists.
insert into public.dashboard_profiles (id, email, role)
select id, email, 'admin' from auth.users where email = 'admin@example.com'
on conflict (id) do update set role = 'admin', active = true;
