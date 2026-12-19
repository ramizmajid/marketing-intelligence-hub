# Funnel quality and speed to lead

**Purpose.** Are leads good, and are they worked fast? Conversion by cohort,
speed to lead, and data health of new contacts.
**Audience / level.** Marketing ops and sales managers; editor.

## Cohorts
Contacts created, or entering a stage, in the period; fiscal quarters.
Combined MQL/SQL stage = the earliest of MQL and SQL entered dates. Test,
import, duplicate and existing-customer contacts excluded by flags set on the
server.

## Figures
| Figure | Definition |
|---|---|
| Conversion to opportunity | Contacts reaching opportunity / combined MQL/SQL contacts, by segment (channel, region, product, source) |
| Speed to lead | Working days from MQL/SQL entry to first sales activity (or Leads object first outreach), median and distribution |
| Data health | Share of new contacts missing key fields (region, country, product, job title, company) |
| Stage velocity | Median days between stages |

## RAG thresholds (defaults, reader-overridable and stored in the browser)
Conversion green at 20%+, amber 10%+; speed green under 1 working day, amber up
to 3; missing data green under 5%, amber up to 15%; segments under 10 contacts
greyed out.

## Data sources
CRM contacts with stage-entered dates (probe property names), activities or
Leads object outreach times.

## Edge cases
SQL can exceed MQL (sales qualifies directly): real behaviour. Working days
need a holiday calendar per region if speed matters.

## Acceptance
Cohort sizes match CRM lists; thresholds documented on the page.
