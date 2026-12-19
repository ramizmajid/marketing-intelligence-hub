# Ad platforms (reporting only)

Examples: Google Ads, Microsoft Advertising, LinkedIn Ads, Meta, TikTok.

**Scope:** read spend and delivery for reporting. Do not build audits,
campaign builders, keyword research, or anything that writes to an ad account.

## Used for

Paid media report, marketing ROI, scorecards, lead generation (spend per MQL),
director pack, migration impact, CPL in the lead explorer.

## Data it must supply

| Grain | Fields |
|---|---|
| Day x campaign | impressions, clicks, spend (home currency), platform conversions (optional) |
| Day x campaign x country | impressions, clicks, spend (for region splits, where supported) |
| Month x platform | spend (for ROI) |
| Campaign | id, name, status, type |

## Connection

- Via a data connector (simplest; one key), or native APIs:
  - **Google Ads API** (developer token, OAuth refresh token, customer id,
    login customer id for manager accounts), GAQL queries.
  - **Microsoft Advertising** reporting API (OAuth).
  - **LinkedIn Marketing API** (OAuth, ad analytics).
  - **Meta Marketing API**, **TikTok Business API**.
- Ask for spend already converted to the home currency when the connector
  offers it; otherwise convert with the FX module by day.

## Definitions

- CTR = clicks / impressions; CPC = spend / clicks; CPM = spend / impressions
  x 1000, all over the period.
- CPL = platform spend / CRM leads attributed to that platform in the same
  window. Platform-level CPL is dependable; per-campaign CPL by campaign-name
  match is best effort (UTM labels often differ from campaign names).
- Platform-reported conversions are not CRM leads; show them separately or
  not at all.

## Gotchas

- **GAQL:** include every field you filter on in the SELECT as well, and
  keep segments consistent between SELECT and WHERE; otherwise queries error
  or return nothing.
- **API versions are retired on a rolling basis.** Blocks roll out gradually,
  so failures look intermittent ("some queries work"). Read the version from
  one helper module, keep a list of blocked versions, and ignore an env pin to
  a dead version.
- **Fields disappear between versions**; probe fields after a bump and wrap
  optional queries so they degrade.
- **Keyword-only views miss Performance Max and other campaign types**; use
  campaign-level spend for totals (otherwise spend reads about a quarter low).
- **Country splits:** campaign x country works on Google and Microsoft; on
  LinkedIn the country split is member-country based and unreliable for
  spend, so exclude LinkedIn from regional spend or apportion and label it.
  Search terms by country are often rejected.
- **CRM cannot always separate Google from Microsoft** (both "paid search");
  use click ids (`gclid`, `msclkid`) and UTMs.
- **Native lead forms** (LinkedIn, Google) create CRM contacts with a
  recognisable submission URL; classify them as the ad platform's leads.
- **Currency**: confirm whether spend is account currency or converted.
