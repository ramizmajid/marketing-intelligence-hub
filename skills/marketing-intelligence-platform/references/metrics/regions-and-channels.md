# Regions, channels and origin groups

## Two different "regions"

1. **A lead's own region**: the CRM's stored region/market field, else
   derived (country, email domain ending, form and page hints, phone prefix).
2. **Region filter on spend, engagement and web data**: every country maps to
   one group in `lib/spend/regions.ts` (ad click country, visitor country,
   recipient market).

Use the same group names for both, and map the lead-level values onto the
groups (for example "Europe" and "Africa" into EMEA) so totals add up.

## Default grouping (edit at intake)

| Group | Countries |
|---|---|
| APAC | Asia Pacific, Australia and New Zealand, optionally Central Asia |
| EMEA (except home region) | Europe, Middle East, Africa, plus border cases you decide (Turkey, Caucasus, Russia) |
| Home region | For example UK and Ireland; a company's home market as its own group |
| Americas | North, Central and South America |
| Other | Unmapped or unknown: a mapping gap to look at, not a zero |

Label groups honestly in the UI: "EMEA (except UK and Ireland)", "Other
(unmapped or unknown)".

## Mapping rules

- Exact match first, then **whole-word match, longest key first**, so
  "Russian Federation" is not matched by "us", "Brunei Darussalam" is not
  Americas. Add common aliases ("Turkiye", "Viet Nam", "Korea, Republic of").
- Email domain endings (.uk, .de, .au...) are a fallback, not a primary rule.
- Phone prefixes: longest first.
- Test every mapped country; unknown goes to Other.

## Splitting spend by region

Platforms report true daily spend without country, and country splits by
month. Split each platform's daily spend by that calendar month's country
shape so regions add up to real spend; a month with no country data sits
under Other with a caveat. If a platform's country split is unusable (for
example member country on some social ad platforms), leave it out of region
views and say so.

## Channels (lead source)

One ordered rule list, first match wins, whole-word matching:

1. Ad click signals: `gclid` Google Ads, `msclkid` Microsoft Ads, LinkedIn
   click ids or `hsa_net=linkedin` LinkedIn Ads, `fbclid`/Meta tags Meta Ads.
2. Explicit mechanisms: inbound email, meeting scheduler, other synced tools.
3. Traffic source with **Direct minimisation**: latest source unless Direct or
   blank, then the original source unless that is also Direct. (Returning
   visitors flip latest source to Direct; minimisation credits the real
   first channel. Measure and report the effect when you introduce it.)
4. Map sources to labels: Organic search (optionally by engine from the
   referrer, whole token), Paid search, Paid social, Organic social, Email,
   Referral, AI referral, Direct, Other campaigns, Offline, Other.

Paid sources missing a click id fold into the ad-platform labels so they
merge. Keep canonical channel labels in the metrics registry.

## Origin groups (for a home page and lead reports)

If the CRM has a lead origin / contact origin property, group values once
(`ORIGIN_GROUPS`) and reuse everywhere:

| Group | Values (example) |
|---|---|
| All | Everything |
| Website | Website (general), direct, organic search, paid search, organic social, paid social, AI referrals, referrals, email marketing |
| Events | In-person and non-webinar events |
| Webinars | Webinar |
| Inbound email | Inbound email |
| Others | Every other value or blank (for contacts: total less the named groups) |

Make Events and Webinars non-overlapping by using the same type mapping as
the events report. "Direct traffic" is often the CRM's fallback when it
cannot see a source: read it as unattributed.
