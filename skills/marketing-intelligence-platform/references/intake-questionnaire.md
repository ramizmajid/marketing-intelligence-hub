# Intake questionnaire

Run this before writing any code. Ask in one message, grouped as below, with
the default shown in brackets so the user can reply "defaults are fine" for
anything they do not care about. Save the answers to `docs/company-profile.md`
using `templates/company-profile.md`.

## How to ask

- Ask everything in one go, numbered, so the user can answer by number.
- Offer the default for every question.
- If the user only names a few tools ("HubSpot, Supermetrics, Ahrefs"), infer
  the categories, fill the rest with "none yet" and confirm in one line.
- Never ask for secret values. Ask only which tools exist; keys go into the
  host's env settings later, by the user.

## Blocking questions (must be answered before code)

1. **CRM.** HubSpot, Salesforce, Pipedrive, Dynamics 365, Zoho, other?
   - Does it have a separate Leads object (sales-owned lead records) as well
     as contacts? [unknown: we will probe]
   - Roughly how many contacts and deals? (sizes the crawl strategy)
2. **Hosting.** Vercel, Netlify, Cloudflare, AWS, other? Which plan? [Vercel]
   - Cron limit on that plan (daily only, hourly)? [daily only]
   - Function timeout? [assume 60 s; 300 s if available]
3. **Database and auth.** Supabase, Postgres + an auth library, Firebase?
   [Supabase]
4. **Fiscal year start month.** [April]
5. **Home currency** and other currencies deals are recorded in. [GBP; list others]
6. **First three reports** from the catalogue. [Home snapshot, lead explorer,
   paid media]

## Tools by category (default "none yet")

7. **Data connector or warehouse:** Supermetrics, Funnel, Windsor.ai,
   Fivetran, Coupler.io, Improvado, Airbyte, BigQuery/Snowflake, or native APIs.
8. **Web analytics:** GA4, Adobe Analytics, Matomo, Plausible, Piwik PRO.
   Which properties or sites? One merged estate or several?
9. **Search console:** Google Search Console (domain or URL-prefix property),
   Bing Webmaster Tools.
10. **SEO platform:** Ahrefs, Semrush, Moz, SE Ranking, Similarweb.
11. **Ad platforms:** Google Ads, Microsoft Advertising, LinkedIn Ads, Meta,
    TikTok. Reporting only.
12. **Email / marketing automation:** the CRM's own, Mailchimp, Klaviyo,
    Marketo, Pardot/Account Engagement, Brevo.
13. **Social:** LinkedIn company page, YouTube channel, Google Business
    Profile, others.
14. **Events and webinars:** CRM marketing events, an events app inside the
    CRM, Zoom Webinars, ON24, Livestorm, Eventbrite, badge-scan apps.
15. **AI visibility / brand radar:** Ahrefs Brand Radar, Semrush AI toolkit,
    Profound, Peec, Otterly, the CRM's AEO tool, none.
16. **Session analytics:** Microsoft Clarity, Hotjar, FullStory, none.
17. **Site speed:** PageSpeed Insights API, CrUX, none. [PageSpeed Insights]
18. **LLM provider:** Anthropic Claude, OpenAI, Google Gemini, Azure OpenAI,
    a local model, none (deterministic sentences only). [none to start]
    - Use it for narrative drafts and notes summaries? [no]
    - Enable **Ask the dashboard**, the in-app assistant that answers
      questions from the reports' own data (built late, phase 10)? [no]
    - Monthly LLM budget and per-user daily question limit? [set a provider
      spend cap; 60 questions per user per day]
    - May the question text be stored for admins to review? [no; store tools
      and reports used only]
19. **BI embeds** to list in the portal: Looker Studio, Power BI, Tableau,
    CRM dashboards. How many, and do any need a separate sign-in?

## Business shape

20. **Regions.** [APAC, EMEA except UK and Ireland, UK and Ireland, Americas,
    Other]. Should the home country be its own region?
21. **Products or propositions** to report by, and where they live in the
    CRM (a contact property, a deal property, inferred from forms/pages).
22. **Lead definition today.** What counts as a lead, MQL, SQL? Which
    lifecycle stages exist? Internal domains and test patterns to exclude?
23. **Channels / origins.** Does the CRM hold a lead origin or contact origin
    property? Which values? [use the CRM's analytics source]
24. **Plans and targets.** Is there a numeric plan (revenue, pipeline, MQLs)
    by month or week? Where does it live?
25. **Website changes.** Any domain merger, migration or relaunch to measure
    before and after? Go-live date?

## Brand and style

26. Brand colours (primary, accent, neutrals, status colours), fonts, logo
    files (light and dark versions), light/dark mode.
27. Locale and spelling [en-GB], date format [D MMM YYYY], week start
    [Monday], house style rules (for example "no em dashes") [none].

## People and access

28. Roles [limited, viewer, editor, admin] and who gets which.
29. Sign-in method [email and password via the auth provider; SSO later].
30. Alert recipients for security alerts (an email or a chat webhook).
31. Countries users normally sign in from [the home country].

## After the answers

- Write `docs/company-profile.md`.
- Echo back a one-screen summary: stack, connectors per category, first
  reports, open questions.
- Propose phase 0 and wait for a go-ahead.
