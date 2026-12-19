# CRM

The CRM is the backbone: contacts (people), companies, deals (revenue),
owners, lifecycle stages, forms, meetings, marketing events, marketing email
stats, and possibly a separate Leads object.

Examples: HubSpot, Salesforce, Pipedrive, Dynamics 365, Zoho. Map every
concept below to your CRM's equivalent and record the mapping in
`docs/company-profile.md`.

## What the platform needs

| Concept | Grain | Fields (map to your CRM) | Used by |
|---|---|---|---|
| Contact | One per person | id, email, first and last name, created date, lifecycle stage, stage-entered dates per stage, original source, latest source and drill-downs, first and recent conversion date and form, first and last page URL, country, phone, region/market, product interest, contact origin, owner, record source | Lead explorer, funnel, lead generation, home |
| Company | One per account | id, name, domain, country, target-account flag, partner type | Influence, ABM |
| Deal / opportunity | One per deal | id, name, amount, currency, home-currency amount, pipeline, stage, stage probability, created, close date, closed won/lost, owner, sales office, product/proposition, direct or indirect, associations to contacts and companies | Revenue, pipeline, ROI |
| Owner / user | One per rep | id, name, team, active | Sales pipeline, leads object |
| Leads object (if present) | One per sales lead | id, name, created, pipeline stage, stage-entered dates, owner, lead origin, disqualification reason, time to first outreach, primary contact, associated deals | Leads object funnel, events, home |
| Form submission | One per submission | form id and name, form type, submitted at, field values | Lead explorer (optional crawl) |
| Meeting | One per booking | created (booked), start time, outcome, title, associated contacts | Lead explorer |
| Marketing event | One per event | name, type, start date, country, cost, attendees with participation state | Events |
| Marketing email | One per send | name, publish date, type, sent, delivered, opens, clicks | Email insights |

## Connection

- **HubSpot**: private app token with read scopes (contacts, companies,
  deals, owners, leads, marketing events, forms, email, imports if you need
  import names). CRM search API for filtered lists; batch read for
  properties and associations; v4 associations API.
- **Salesforce**: connected app (OAuth JWT bearer or client credentials) and
  SOQL; Bulk API for large extracts; Leads and Contacts are separate
  objects, Opportunities carry `CurrencyIsoCode` and `ConvertedAmount`
  only with multi-currency on.
- **Pipedrive**: API token; persons, organisations, deals, leads (a separate
  inbox object), activities.
- **Dynamics 365**: Dataverse Web API with an app registration; leads,
  contacts, opportunities; `transactioncurrencyid` and base amounts.
- **Zoho CRM**: OAuth self client; Leads, Contacts, Deals modules; COQL.

## Gotchas learned the hard way

- **Stage-entered date properties vary by CRM and even by portal.** In
  HubSpot the `hs_v2_date_entered_<stage>` properties are populated while the
  older `hs_date_entered_<stage>` names can be empty. Probe a few known
  contacts before building a funnel.
- **Search caps and rate limits.** HubSpot search returns at most 10,000
  results per query and allows about 4 search requests per second. Split by
  created-date windows (recursively halve a window that hits the cap) and
  run sequentially with pacing; retry 429 "secondly limit" with backoff.
- **Home-currency amounts are not reliable.** A "home currency amount" field
  is often the deal-currency number copied at rate 1.0 on most non-home deals.
  Detect copies and convert yourself (`metrics/money-and-fx.md`).
- **Bulk updates fake history.** A CRM migration or bulk lifecycle update can
  stamp thousands of contacts with the same stage date. Find those spikes and
  start reporting after them (state the start date on the page).
- **Lead objects are new.** A Leads object may only have records from the day
  it was switched on. Comparisons before that date are "Not available" or
  "Partial", never zero.
- **Latest source flips to Direct** when a known person returns directly. Use
  "Direct minimisation": latest source unless Direct or blank, then original.
- **Paid search cannot always tell Google from Microsoft.** Both can be
  `PAID_SEARCH`. Use click ids and UTMs in the first/last URL (`gclid`,
  `msclkid`, `utm_source=bing`, `li_fat_id`, `hsa_net=linkedin`) before the
  generic rule.
- **Placeholders fragment campaigns**: "auto-tagged PPC", "unknown keywords
  (SSL)", "(not set)", "(none)", meeting-link sources. Filter them.
- **Contact message is current, not historical.** Outside a form-submission
  crawl, the contact's message property can come from an older enquiry.
- **Pop-up and blog-comment forms** may not appear in submission crawls;
  catch them via conversion dates.
- **Owners can be archived**: show "inactive owner", and "Unassigned" for none.
- **Inter-company deals and test pipelines** inflate revenue; exclude by
  name pattern or pipeline id, and say so.
- **Associations are many-to-many.** Count a deal once in totals even when it
  is linked to several leads or events.

## Caching

Daily snapshot per report; incremental syncs with a weekly full refresh;
store the properties list per report in one place.
