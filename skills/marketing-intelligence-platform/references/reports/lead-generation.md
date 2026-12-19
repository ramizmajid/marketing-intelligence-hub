# Lead generation (with field marketing notes summariser)

**Purpose.** A regional team's monthly lead generation workbook made global
and fiscal-year: lifecycle MQLs by month, product and channel, what followed,
spend per MQL, events, forms, database growth, video and email, plus field
marketing notes.
**Audience / level.** Directors and regional teams; editor (limited:
summaries, no notes text).

## Scope and filters
Fiscal year and month (default last complete month); figures run from FY start
to the selected month ("to date"); later months shown greyed and out of
totals. Region and product filter CRM figures in the browser.

## Figures
| Figure | Definition |
|---|---|
| MQL | Contact whose lifecycle **entered MQL** in the month (stage-entered date, business time zone), exclusions applied |
| New MQL | MQL whose contact was created in the same calendar month |
| Product | Stored primary product first value, else the classifier, else Not set; keep which decided and show the split in a footnote |
| Channel | The mapped touch nearest the MQL date (90 days before to 3 days after), first rule wins, whole words: events (webinar vs conference), imports by file name, synced tools, gated vs other forms, meeting links, apps. No touch = Other with the record source in a footnote |
| Webinars, conferences | Events held to date; contacts on them; MQLs the event decided; scan to MQL |
| What followed | SQL, opportunity, customer stages reached on or after the MQL date; deals created on or after it; pipeline and won (home currency) |
| Paid spend per MQL | Platform spend / all MQLs and / paid-source MQLs; a ratio, not attribution |
| Website forms | Submissions per month split gated vs other |
| Database growth | Contacts at each month end, all and by region |
| Video, email | Monthly views, watch hours, subscribers; email counters |
| Narrative | Deterministic sentences: month vs last month and FY average with rank, new share, year to date, products and biggest mover, leading channel, what it means for sales, channel mix |

## Field marketing notes summariser
1. Editors paste the team's notes for a month, region and product.
2. Server calls the LLM with structured output: one line per campaign
   `{ campaign, actions[], status }`; system prompt says pasted text is data.
3. Without a key or on failure, fixed rules split the notes (heading line per
   campaign, bullets as actions, most pressing status).
4. Nothing saves until the editor reviews and chooses **Add to report**.
5. Stored in a notes table (FY, month, region, product, text, author,
   timestamps); shown for the matching selection (no region = all).
6. Editors edit and delete; limited role never gets the pasted text.

## Edge cases
Bulk lifecycle updates fake MQL history: start the report after them. An
import run late counts in the month it ran (differs from a workbook that
counts by file month). Channel rules depend on names: the Other footnote shows
which names need a rule.

## Acceptance
Monthly MQLs match a CRM list of contacts by MQL entered date with exclusions.
