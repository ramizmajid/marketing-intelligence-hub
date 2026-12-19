-- 006 Hand-entered costs, FX rate cache and report notes
-- Required for: marketing ROI costs, historical FX, notes boxes and field notes. Safe to re-run.

create table if not exists public.marketing_costs (
  id bigserial primary key,
  month date not null,                 -- first day of the month
  category text not null check (category in ('events', 'agencies', 'tools', 'content', 'email', 'other')),
  amount numeric(14,2) not null,       -- home currency
  product text,                        -- optional tag
  note text,
  created_by uuid,
  created_at timestamptz not null default now(),
  unique (month, category, product)
);

create table if not exists public.fx_rates (
  currency text not null,
  rate_date date not null,
  units_per_home numeric(18,8) not null,  -- units of currency per 1 home currency, as published
  source text not null default 'ecb',
  primary key (currency, rate_date)
);

create table if not exists public.report_notes (
  id bigserial primary key,
  report_id text not null,
  period_key text not null,            -- e.g. m-2026-11, w-2026-11-02
  body text not null,
  ai_fingerprint text,
  ai_model text,
  ai_generated_at timestamptz,
  updated_by uuid,
  updated_at timestamptz not null default now(),
  unique (report_id, period_key)
);

create table if not exists public.field_notes (
  id bigserial primary key,
  fiscal_year text not null,
  month date not null,
  region text,
  product text,
  campaign text not null,
  summary text,
  actions jsonb not null default '[]'::jsonb,
  status text,
  pasted_text text,                    -- never sent to the limited role
  summarised_by text,                  -- model name or 'rules'
  author uuid,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.marketing_costs enable row level security;
alter table public.fx_rates enable row level security;
alter table public.report_notes enable row level security;
alter table public.field_notes enable row level security;
