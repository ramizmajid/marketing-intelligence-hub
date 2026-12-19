# Starter prompts

Ready-to-paste prompts for after the skill is installed. Replace the parts in
angle brackets. Each prompt names the skill so any assistant loads it.

## The first prompt (scaffold)

```text
Use the marketing-intelligence-platform skill to scaffold an internal
marketing intelligence dashboard for my company, <Company>.

My stack and tools:
- CRM: <HubSpot | Salesforce | Pipedrive | Dynamics 365 | Zoho>
- Data connector: <Supermetrics | Funnel | Windsor.ai | Fivetran | Coupler.io | native APIs>
- Web analytics: <GA4 | Adobe | Matomo | Plausible | Piwik PRO>
- Search console: <Google Search Console | Bing Webmaster>
- SEO platform: <Ahrefs | Semrush | Moz | SE Ranking | Similarweb>
- Ad platforms (reporting only): <Google Ads, Microsoft Ads, LinkedIn Ads, Meta>
- Social: <LinkedIn page, YouTube, Google Business Profile>
- Hosting: <Vercel | Netlify | Cloudflare | AWS>, database/auth: <Supabase | Postgres + auth | Firebase>
- Fiscal year starts in <April>, home currency <GBP>, regions <defaults>.

Start with the intake questionnaire for anything I have not answered, write
docs/company-profile.md, then do phase 0 of the build plan and stop.
```

## Short version

```text
Use the marketing-intelligence-platform skill. Ask me the intake questions,
then scaffold phase 0 and stop.
```

## Phase prompts

```text
Continue with phase 1 of the marketing-intelligence-platform build plan:
sign-in, signed session cookie, roles (limited, viewer, editor, admin), the
sidebar from data/reports.json and the admin users page. Stop at the phase
verification and report.
```

```text
Phase 2: add the report access admin page, the menu editor with autosave, the
security monitor and the /admin/system page. Enforce report access on the
server and record refusals.
```

```text
Phase 3: build the data layer. Create server-only clients for <my CRM> and
<my data connector>, the cache and sync-runs tables, the cron route pattern
and one daily snapshot per connector. Keep every cron daily or slower.
```

```text
Phase 4: build the metric contract: definitions registry and page, the lead
engine with whole-word keyword matching and dedupe, regions, channels, FX
with money hover, fiscal year and period helpers, number formatting. Tests
for every rule.
```

```text
Phase 5: build the <home snapshot | lead explorer | web analytics | paid
media> report from the report catalogue. Reconcile one month against the
source tool and write the reconciliation in the PR description.
```

## Report prompts

```text
Build the director monthly pack from the report catalogue. Include the
current month to date with like-for-like comparisons and the plan pro-rated
by days elapsed. Every card links to its source report.
```

```text
Build the lead explorer. Our lead paths are <forms, meetings, inbound email,
ad lead forms, events>. Internal domains to exclude: <domains>. MQL rule:
<rule>. SQL rule: <rule>. Show stage, source, region and campaign tables,
removed duplicates, and a diagnostics tab.
```

```text
Build the CRM Leads object funnel with the owner stage table. Our Leads
object started on <date>: any comparison before that date must show Not
available or Partial, never zero.
```

```text
Build the revenue report with FX conversion. Deals are recorded in <GBP,
USD, EUR, SGD>. Do not trust the CRM home-currency amount; convert and show
the original on hover.
```

```text
Build the marketing ROI report: hand-entered costs plus ad spend by month,
leads and MQLs from the lead engine, pipeline and won from the marketing
pipeline attribution, with a 0 to 3 month lag option and the caveats on the
page.
```

```text
Build the website migration impact report for our move from <old domains>
to <new domain> on <go-live date>: numbers only, before and after, presets
for the first 7, 30, 60, 90 days and since go-live, and a switch between
previous period and same period last year.
```

```text
Build the lead generation report with the field marketing notes summariser.
Use <LLM provider> for one line per campaign with structured output; fall
back to fixed parsing rules without a key. Nothing saves until an editor
reviews it.
```

```text
Build the paid media report (reporting only, no account changes) for
<Google Ads, Microsoft Ads, LinkedIn Ads> via <connector>, spend in <home
currency>, with region split by click country.
```

```text
Build the AI referral traffic and AI visibility report: AI assistant
sessions from <web analytics>, and share of voice and citations from <AI
visibility tool>. Keep visits and answers in separate panels.
```

```text
Phase 10: build Ask the dashboard from the marketing-intelligence-platform
skill (references/architecture/ask-the-dashboard.md). Provider: <Anthropic
Claude | OpenAI | Gemini | Azure OpenAI>. Start with the KPI summary, leads
by channel, web analytics and find-a-report tools. Read only, tools offered
and re-checked per role from the report access settings, limited role gets
summaries only, every answer cites the report and period, <60> questions
per user per day. Add golden-question checks against the reports.
```

## Maintenance prompts

```text
A number on <report> looks wrong. Use the marketing-intelligence-platform
skill's troubleshooting order: system page, metric definition, then source.
Tell me which it is before changing code.
```

```text
Add a new metric <name> to the definitions registry, docs/METRICS.md and its
test, then use it on <report>.
```

```text
Review the app against the skill's non-negotiable rules and list every
breach with file and line.
```
