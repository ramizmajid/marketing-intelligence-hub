# Attribution, influence and ROI caveats

Different questions need different engines. They are not expected to agree;
say which one a figure comes from.

## 1. Lead-to-deal, contact level (marketing pipeline)

- Leads are the lead engine's population.
- Deals linked through the CRM's native contact-to-deal association (more
  reliable than email matching).
- **Any-touch with a lookback**: a deal counts as fed by a lead if the lead
  had at least one marketing touch before the deal was created within a
  lookback window (90, 180 or 365 days; 180 is a sensible default, chosen
  from the company's own data), or at any point while the deal was open. A
  touch after the deal closed does not count.
- One deal counted once. For channel splits, credit the channel of the lead
  whose last touch on or before deal creation is most recent (earliest-touch
  lead if none).
- Deals outside the window are shown as "out of window", not hidden.

## 2. Company level (companies influenced / ABM)

- Unit is the **company**: a deal is influenced when marketing touched anyone
  at the deal's company, on the deal or not.
- Match CRM companies, deals and marketing contacts by company id, then email
  domain, then exact name, then fuzzy name (first hit wins, with confidence
  high/medium/low). Keep a reviewed rejection list for wrong matches.
- A touch counts if dated no earlier than deal creation minus the channel's
  lookback (for example 365 days for forms, organic, events, referrals; 180
  for paid, social, email clicks, direct) and no later than the close date
  (or now for open deals). Lookbacks overridable per channel.
- **Sourced** (a touch before creation) vs **in-flight** (all touches after
  sales created it): shown side by side, never added.
- **All-touch** gives every touching channel the full deal value (channel
  totals exceed the total by design); first-touch and last-touch views beside it.
- **Qualified influence** counts only touches that show buying behaviour;
  activity without buying signals is "audit only" and out of headlines.
- Monthly-only sources (for example ad visibility by month) date touches mid
  month and flag them approximate.
- Target accounts: the CRM's target-account flag or a named list, resolved by
  company id, never by name. Coverage ladder: no CRM record, cold, reached,
  engaged, multi-threaded, committee engaged.
- Intent score 0 to 100 from graded touches (tier, recency decay, diminishing
  returns); bands for reading, not thresholds.

## 3. Platform ROI

- Paid ROI = won revenue of deals credited to a paid channel / paid spend,
  shown as won per 1 unit of spend.
- Costs: ad spend by month (connector, home currency) plus hand-entered costs
  (events, agencies, tools, content, email, other) in a table. Channel costs
  set against that channel; shared costs only in marketing overall.
- Lag option 0 to 3 months: cost month m against outcomes in month m + lag;
  months not reached yet are flagged, not zero.
- Filtering by product: paid media and untagged costs stay whole (understates
  one product's ROI rather than overstating it); costs tagged to another
  product drop.
- Missing cost prompt: a started month with no hand-entered cost, or missing a
  channel entered in two or more other months, is flagged.

## Caveats to print on every attribution page

- Attribution is inference; deals have many causes.
- CRM-attributed leads do not equal platform-reported conversions.
- Spend per MQL divides platform spend by CRM MQLs: a ratio, not attribution.
- Matching by name (events, campaigns) breaks on renames; unmatched counts
  are shown.
- Currency converted at the stated rate.
