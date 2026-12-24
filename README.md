# Marketing Intelligence Hub

[![Buy me a coffee](https://img.shields.io/badge/Buy%20me%20a%20coffee-support-FFDD00?style=flat&logo=buymeacoffee&logoColor=black)](https://buymeacoffee.com/ramz) [![Licence: MIT](https://img.shields.io/badge/licence-MIT-blue.svg)](LICENSE) [![Agent Skills](https://img.shields.io/badge/Agent%20Skills-compatible-6f42c1.svg)](https://agentskills.io)

One skill that lets your AI assistant build an internal marketing intelligence platform for your company: CRM, ads, web, search, SEO, social, email, events and revenue in one signed-in dashboard, with every number defined once and explained on the page.

If this saves you a few weeks of work, you can [buy me a coffee](https://buymeacoffee.com/ramz).

## What it builds

A private web app (Next.js, TypeScript, Postgres, serverless by default; every layer swappable) with:

- **A portal shell**: sign-in, roles (limited, viewer, editor, admin), sidebar, search, favourites, recent, home snapshot.
- **Native reports** computed from your own tools, saved as daily snapshots and rebuilt on demand.
- **Embedded BI**: your existing Looker Studio, Power BI or CRM dashboards listed beside the native reports, with health and staleness checks.
- **Governance**: per-report access settings and a menu editor (no code change), autosave, an audit log and a security monitor with alerts.
- **A metric contract**: one definitions registry in code, one lead engine, regions, channels, FX with money hover, fiscal year and honest comparisons.
- **Ask the dashboard (optional)**: an in-app AI assistant that answers plain-language questions by tool calling over the reports' own data, cites the report and period, stays read only and sees only what each person may view. Anthropic Claude by default; OpenAI, Gemini, Azure OpenAI or a local model also work.
- **A consistent report kit**: one filter bar, one table (left-aligned, trimmed text with full value on hover), compact big numbers with exact figures in exports, a "what the numbers say" list, PDF/CSV/HTML downloads, accessible charts, loading skeletons.

The skill runs an intake first (your CRM, connectors, tools, regions, fiscal year, currency, brand, roles, hosting), then builds phase by phase.

## Supported AI tools

| Tool | How it reads the skill |
|---|---|
| Claude Code | `skills/marketing-intelligence-platform/SKILL.md` (skill or plugin) |
| OpenAI Codex | `AGENTS.md` and the Codex plugin |
| Cursor | `.cursor/rules/marketing-intelligence-platform.mdc` |
| GitHub Copilot | `.github/copilot-instructions.md` |
| Gemini CLI | `GEMINI.md` |
| Windsurf | `.windsurfrules` |
| Any other assistant | Point it at `skills/marketing-intelligence-platform/SKILL.md` |

All adapters are thin pointers to the same canonical content.

## Install

### Option 1: skills CLI (recommended)

```bash
npx skills add ramzgrowthlab/marketing-intelligence-hub
```

From inside an agent session, name the agent so it installs where that agent looks:

```bash
npx skills add ramzgrowthlab/marketing-intelligence-hub -a claude-code
```

Or with the GitHub CLI:

```bash
gh skill install ramzgrowthlab/marketing-intelligence-hub --all --agent claude-code
```

### Option 2: Claude Code plugin

```bash
/plugin marketplace add ramzgrowthlab/marketing-intelligence-hub
/plugin install marketing-intelligence-platform
```

Outside an interactive session:

```bash
claude plugin marketplace add ramzgrowthlab/marketing-intelligence-hub
claude plugin install marketing-intelligence-platform@marketing-intelligence-hub
```

### Option 3: OpenAI Codex

```bash
codex plugin marketplace add ramzgrowthlab/marketing-intelligence-hub
```

Then run `/plugins` in a Codex session and install **marketing-intelligence-platform**. Codex also reads `AGENTS.md` if you clone the repo into your project.

### Option 4: Cursor

Clone the repo into your project (for example `.agents/marketing-intelligence-hub`) and copy the rule:

```bash
git clone https://github.com/ramzgrowthlab/marketing-intelligence-hub.git .agents/marketing-intelligence-hub
mkdir -p .cursor/rules
cp .agents/marketing-intelligence-hub/.cursor/rules/marketing-intelligence-platform.mdc .cursor/rules/
```

Edit the paths in the copied rule to start with `.agents/marketing-intelligence-hub/`.

### Option 5: GitHub Copilot

Clone as above, then add the contents of `.agents/marketing-intelligence-hub/.github/copilot-instructions.md` to your project's `.github/copilot-instructions.md`, with the paths prefixed by the clone folder.

### Option 6: Gemini CLI

Clone as above and add a line to your project's `GEMINI.md`:

```text
For marketing dashboard work, follow .agents/marketing-intelligence-hub/skills/marketing-intelligence-platform/SKILL.md
```

### Option 7: Windsurf

Clone as above and append `.agents/marketing-intelligence-hub/.windsurfrules` to your project's `.windsurfrules`, with the paths prefixed by the clone folder.

### Option 8: clone, copy or submodule (any assistant)

```bash
# copy the skill into the cross-agent folder
git clone https://github.com/ramzgrowthlab/marketing-intelligence-hub.git
cp -r marketing-intelligence-hub/skills/* .agents/skills/

# or keep it updatable
git submodule add https://github.com/ramzgrowthlab/marketing-intelligence-hub.git .agents/marketing-intelligence-hub
```

Then tell your assistant: "Read `.agents/skills/marketing-intelligence-platform/SKILL.md` and follow it."

## Quick start

Paste this after installing, with your own tools:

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

Once the core reports are live, add the assistant:

```text
Use the marketing-intelligence-platform skill to build Ask the dashboard
(phase 10) with <Anthropic Claude | OpenAI | Gemini | Azure OpenAI>. Read
only, one tool per report calling the reports' own fetchers, tools checked
against each person's report access, every answer cites the report and
period.
```

Follow-up prompts for every phase and every report are in [`references/starter-prompts.md`](skills/marketing-intelligence-platform/references/starter-prompts.md).

## Tools by category

Pick what you use; the platform works with any subset.

| Category | Examples | Used for |
|---|---|---|
| CRM | HubSpot, Salesforce, Pipedrive, Dynamics 365, Zoho | Leads, lifecycle, deals, revenue, owners, events, email |
| Data connector / warehouse | Supermetrics, Funnel, Windsor.ai, Fivetran, Coupler.io, Improvado, Airbyte, native APIs | One API for ads, analytics, search and social |
| Web analytics | GA4, Adobe Analytics, Matomo, Plausible, Piwik PRO | Sessions, channels, key events, AI referrals |
| Search console | Google Search Console, Bing Webmaster Tools | Clicks, impressions, position, branded split |
| SEO platform | Ahrefs, Semrush, Moz, SE Ranking, Similarweb | Authority, referring domains, competitors |
| Ad platforms | Google Ads, Microsoft Advertising, LinkedIn Ads, Meta, TikTok | Spend and delivery (reporting only) |
| Email / marketing automation | CRM email, Mailchimp, Klaviyo, Marketo, Account Engagement, Brevo | Sends, opens, clicks, by region |
| Social | LinkedIn page, YouTube, Google Business Profile | Organic reach, video, local search |
| Events / webinars | CRM marketing events, Zoom, ON24, Livestorm, Eventbrite, badge scanners | Event leads and event ROI |
| AI visibility / brand radar | Ahrefs Brand Radar, Semrush AI toolkit, Profound, Peec, Otterly | Share of voice and citations in AI answers |
| Session analytics | Microsoft Clarity, Hotjar, FullStory | Behaviour on pages |
| Site speed | PageSpeed Insights, CrUX | Core Web Vitals |
| LLM provider | Anthropic Claude, OpenAI, Gemini, Azure OpenAI, local models | Optional narrative drafts, notes summaries and the Ask the dashboard assistant |
| Hosting | Vercel, Netlify, Cloudflare, AWS | Runtime and scheduled jobs |
| Database / auth | Supabase, Postgres + any auth, Firebase | Sign-in, roles, snapshots, history |
| BI embeds | Looker Studio, Power BI, Tableau, CRM dashboards | Portal entries |

Each category has a reference file covering what it is used for, the fields and grain it must supply, connection patterns (server-side key, OAuth, service account, MCP connector), caching and rate limits, and gotchas learned in production.

## Reports

| Group | Reports |
|---|---|
| Leadership | Director monthly pack (with month to date and pro-rated plan), weekly performance, KPI dashboard, region and product scorecards, brand and visibility, home snapshot |
| Leads and funnel | Lead explorer, CRM Leads object funnel (owner stage table, honest comparisons), lead generation (field notes summariser), funnel quality and speed to lead, marketing pipeline (uploads and missing-data finder) |
| Revenue | Revenue (with FX), marketing ROI, reverse pipeline / plan vs actual, companies influenced and target accounts |
| Channels | Paid media, web analytics, search console, SEO authority, site speed, AI referral traffic and AI visibility, LinkedIn organic, YouTube, Google Business Profile, email insights, events and webinars ROI |
| Change | Website migration or merger impact (numbers only, before and after) |
| Portal | Embedded BI viewer |
| Assistant (optional) | Ask the dashboard: tool calling over the reports' data, cited, role-aware, read only |

Out of scope by design: ad account audits, campaign builders, keyword research and anything that writes to an ad account.

## Structure

```
marketing-intelligence-hub/
├── skills/
│   └── marketing-intelligence-platform/
│       ├── SKILL.md                    workflow, rules and router
│       └── references/
│           ├── intake-questionnaire.md
│           ├── build-plan.md
│           ├── starter-prompts.md
│           ├── architecture/           blueprint, auth, access, security, data layer, env, runbook, deploy, tests, AI assistant
│           ├── connectors/             one file per tool category
│           ├── metrics/                library, leads, regions and channels, FX, periods, attribution
│           ├── design/                 design system and shared components
│           ├── reports/                catalogue plus one spec per report
│           └── templates/              company profile, env example, report registry example, SQL
├── .claude-plugin/                     Claude Code marketplace and plugin
├── .codex-plugin/  .agents/plugins/    Codex plugin and marketplace
├── .cursor-plugin/  .cursor/rules/     Cursor plugin manifest and rule
├── .github/copilot-instructions.md     Copilot
├── AGENTS.md  CLAUDE.md  GEMINI.md  .windsurfrules
├── CONTRIBUTING.md  VERSIONS.md  LICENSE
└── README.md
```

## Related

- [multi-touch-attribution-hub](https://github.com/ramzgrowthlab/multi-touch-attribution-hub) - a companion skill that goes deep on one hard problem this platform touches: multi-touch, account-level marketing attribution. Identity resolution between anonymous marketing data and CRM companies, touch quality grading, account intent scoring, target-account coverage and double-counting control. Use this repo for breadth across every marketing channel; use that one for depth on which accounts marketing actually reached and influenced. They can be built side by side.

## Contributing

Real-world corrections are the most useful contribution: a connector gotcha, a definition that survived scrutiny, a missing edge case. See [CONTRIBUTING.md](CONTRIBUTING.md). Please keep everything generic: no company names, ids, URLs or secrets.

## Licence

MIT, copyright Rameez Majeed. See [LICENSE](LICENSE).
