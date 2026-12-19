# Report catalogue

Each report has its own file with: purpose, audience and default role,
filters, KPIs, tables and charts, metric definitions, data sources by
category, edge cases, acceptance checks. Build order suggestions are in
`../build-plan.md`.

Default role for every new report is **admin only** until an admin opens it
on the access page. "Suggested level" below is what most companies choose.

| Report | File | Audience | Suggested level | Snapshot |
|---|---|---|---|---|
| Home snapshot | `home-snapshot.md` | Everyone | viewer | reads others |
| Director monthly pack | `director-pack.md` | Directors, board | admin/editor | per month |
| Weekly performance | `weekly-performance.md` | Marketing team, management meeting | viewer | nightly |
| KPI dashboard | `kpi-dashboard.md` | Marketing team | viewer | daily |
| Region and product scorecards | `scorecards.md` | Regional and product leads | editor | daily |
| Brand and visibility | `brand-visibility.md` | Marketing leadership | viewer | daily |
| Lead explorer | `lead-explorer.md` | Marketing ops | viewer | daily per preset |
| CRM Leads object funnel | `leads-object-funnel.md` | Sales and marketing managers | editor | daily |
| Lead generation | `lead-generation.md` | Directors, regional teams | editor | daily |
| Marketing pipeline | `marketing-pipeline.md` | Marketing ops, finance | editor | on upload + daily |
| Reverse pipeline / plan vs actual | `reverse-pipeline.md` | Leadership | editor | daily |
| Revenue | `revenue.md` | Leadership, sales | editor | daily |
| Marketing ROI | `marketing-roi.md` | Marketing leadership, finance | editor | per FY |
| Companies influenced / ABM | `companies-influenced.md` | Marketing and sales leadership | editor | daily |
| Funnel quality and speed to lead | `funnel-quality.md` | Marketing ops, sales managers | editor | daily |
| Events and webinars ROI | `events-webinars.md` | Events team | viewer (limited: summaries) | daily |
| Paid media | `paid-media.md` | Paid team | viewer | daily |
| Web analytics | `web-analytics.md` | Web and content team | viewer | daily |
| Search console | `search-console.md` | SEO team | viewer | daily |
| SEO authority | `seo-authority.md` | SEO team | viewer | weekly |
| Site speed | `site-speed.md` | Web team | viewer | daily batch |
| AI referral traffic and AI visibility | `ai-traffic-visibility.md` | SEO, leadership | viewer | daily |
| LinkedIn organic | `linkedin-organic.md` | Social team | viewer | daily |
| YouTube | `youtube.md` | Video and social team | viewer | daily |
| Google Business Profile | `google-business-profile.md` | Local and brand | viewer | daily |
| Email insights | `email-insights.md` | Email team | viewer | daily |
| Website migration / merger impact | `website-migration-impact.md` | Web team, leadership | viewer | on demand jobs |
| Embedded BI portal | `embedded-bi-portal.md` | Everyone | per entry | none |
| Ask the dashboard (AI assistant, optional) | `../architecture/ask-the-dashboard.md` | Everyone signed in; answers limited to the reports each person may view | viewer (limited: summaries) | reads others |

## Shared expectations for every report

- Shared filter bar, DataTable, BigNumber, MoneyHover, NarrativeList, Download
  menu, accessible charts, skeleton and error page.
- Footnotes: source per section, data age, warnings, definitions link.
- "Not available" with reason for any failed or absent source.
- Limited role: summaries only (server strips names, ids, companies).
- Pure `model.ts` with tests; `fetch.ts`; `snapshot.ts` with a version.
- Acceptance: reconcile one closed period with the source tool.
