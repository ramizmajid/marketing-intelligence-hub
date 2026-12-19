# Environment variables and migrations

## Env var inventory pattern

- Set in the host's settings (production and preview) and in `.env.local`
  for development. **Env changes need a redeploy** on most hosts.
- Keep `.env.example` with every name, grouped, no values. The runbook has
  the same table with "powers" and "required for".
- The system page lists which are present (never values).
- `NEXT_PUBLIC_*` (or the framework's public prefix) only for values safe in
  the browser. Everything else is server-only.
- Private keys with line breaks: accept both real newlines and literal `\n`
  and normalise on read; in `.env.local` wrap in double quotes. A malformed
  key often surfaces as an OpenSSL "DECODER routines::unsupported" error.
- Do not put inline comments after values; some loaders keep them.
- Rotate in the provider, update the host, redeploy, confirm on the system
  page. Treat anything pasted into a chat or screenshot as exposed.

### Groups (names are suggestions; keep a consistent prefix per tool)

| Group | Example names | Powers |
|---|---|---|
| Database | `DATABASE_URL` or `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY`, `SUPABASE_SERVICE_ROLE_KEY` | Auth, roles, history. Service key server-only |
| Sessions | `DASHBOARD_SESSION_SECRET` | Signed cookies |
| Cron | `CRON_SECRET` | Cron bearer auth |
| CRM | `CRM_ACCESS_TOKEN` (or `HUBSPOT_ACCESS_TOKEN`, `SALESFORCE_*`) | Every CRM report |
| Data connector | `CONNECTOR_API_KEY` (e.g. `SUPERMETRICS_API_KEY`) plus per-source account ids | Ads, web, search, social |
| Native APIs | `GOOGLE_ADS_*`, `GA4_*`, `GSC_*` (service account email and key) | When not using a connector |
| SEO platform | `AHREFS_API_TOKEN` / `SEMRUSH_API_KEY` | SEO authority, brand radar |
| Site speed | `PAGESPEED_API_KEY` | Site speed |
| Session analytics | `CLARITY_API_TOKEN`, `CLARITY_PROJECT_ID` | Behaviour |
| LLM | `LLM_PROVIDER`, the provider's key (e.g. `ANTHROPIC_API_KEY`, `OPENAI_API_KEY`), `NARRATIVE_MODEL`, `ASSISTANT_ENABLED`, `ASSISTANT_MODEL`, `ASSISTANT_QUESTIONS_PER_DAY` | Optional narrative drafts, notes summariser, Ask the dashboard |
| Email sending | `RESEND_API_KEY` (or SMTP) , `ALERTS_EMAIL`, `ALERTS_EMAIL_FROM` | Alerts, digests |
| Chat alerts | `ALERTS_TEAMS_WEBHOOK_URL` / `ALERTS_SLACK_WEBHOOK_URL` | Alerts |
| Security | `SECURITY_ALERT_EMAIL`, `SECURITY_USUAL_COUNTRIES`, `SECURITY_BLOCK_AI_BOTS`, `SECURITY_SESSION_RATE_MAX` | Security monitor |
| FX | `FX_RATES_OVERRIDE` (JSON, home currency per unit) | Money conversion |
| App | `DASHBOARD_URL`, `HOME_CURRENCY`, `FISCAL_YEAR_START_MONTH` | Links, defaults |

Account and channel ids (ad accounts, page ids, property ids) belong in env
or a config file, never hard-coded in components; document their defaults
in the runbook only as placeholders.

## Migrations pattern

- One `.sql` file per change in `supabase/` (or `migrations/`), numbered.
- Each file is **idempotent** (`create table if not exists`, `alter table ...
  add column if not exists`, `create or replace function`), safe to re-run.
- Each file starts with a header: purpose, required for, depends on.
- Row level security on; server writes use the service role; no public
  read/write on tables holding personal data.
- List each migration in the runbook (number, file, purpose, required for)
  and in `MIGRATIONS` on the system page, which checks that the table or
  column exists.
- A feature whose migration has not run degrades visibly: the page says
  which migration is missing; the rest of the report works.
- First two migrations: roles and profiles, then everything else in any
  order.

Starter files are in `templates/sql/`.
