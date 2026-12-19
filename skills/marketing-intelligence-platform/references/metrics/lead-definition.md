# Lead definition

The most important definition. One engine produces lead rows; every surface
counts from it.

## 1. Lead paths (map to your CRM)

A lead row is created when a person does one of these inside the window:

| Path | Trigger (generic) | Row date |
|---|---|---|
| Conversion | Contact's recent or first conversion date in window | That date |
| Form submission crawl (optional, slower, more accurate) | Each submission of real forms in window (skip pop-ups and comment forms) | Submission time |
| Native ad lead form | Contact created from an ad platform lead form (recognisable submission URL) | Created date if no conversion date |
| Paid-source safety net | Contact created in window whose original source is paid search or paid social | First present of conversion dates or created date, must be in window |
| Inbound email | Contact whose origin is inbound email **and** record source is the conversations inbox | Created date (count once, in the month it arrived) |
| Meeting booked | Meeting booked in window, not cancelled, with an allowed booking-page title | Booking date |
| Other synced sources | Contacts synced from another tool with a token in source fields | Created date |
| Event attendee | One row per attendee per event, event start in window | Event start |

Decide and document whether a form submission crawl is on. With it off, a
person who submitted in the window and again later is missed (their recent
conversion date moved), and message and form come from the contact's latest
values, which can change the stage. Keep the setting the same across reports
or label the difference.

## 2. Exclusions

- Internal and partner/agency email **domains**, matched as whole domain
  labels (the domain or a subdomain of it), so `latest.com` is not caught by
  `test.com`.
- Names containing the **word** "test" (test, tests, tester, testing, test1;
  not "Testa").
- Event rows also need an email.
- Count excluded rows and show the count ("excluded: n rows").
- Decide explicitly about students, competitors, existing customers and
  personal email domains; by default they count.

## 3. Stage (Lead / MQL / SQL), rule-based for website rows

First rule that matches wins. Adapt the keyword lists to the company.

| Order | Rule | Result |
|---|---|---|
| 1 | Message contains a disqualifier (vendor outreach, wrong number, unsubscribe, recruiter, guest post, SEO services...) | Lead |
| 2 | Message is non-blank and 3 characters or fewer | Lead (junk) |
| 3 | Form is a quiz, newsletter or other low-intent capture | Lead |
| 4 | Meeting booked | SQL |
| 5 | Inbound email (unless the lifecycle stage was deliberately set back to lead) | SQL |
| 6 | Form name has sales intent: request a quote, demo, trial, pricing, contact sales, book a meeting, consultation | SQL |
| 7 | Message has sales intent: quote, pricing, demo, order, tender, RFQ, RFP, purchase, procure (plus explicit inflections: demonstration, quoted, purchasing, procurement) | SQL |
| 8 | Optional: paid search lead with no SQL signal | MQL (decide per company; state it) |
| 9 | Form is content download: whitepaper, guide, ebook, report, case study, webinar | Lead |
| 10 | Form is a contact or enquiry form: contact us, enquiry, get in touch, request information, expert advice | MQL |
| 11 | Message (trimmed) at least 25 characters | MQL |
| 12 | Anything else | Lead |

Event attendees usually take their stage from the **CRM lifecycle** (ever
reached MQL or beyond, as of today) instead of rules. Mixing the two in one
MQL+ total is a judgement call: state it on the page.

Keep the thresholds as named constants so they can be tuned rather than
reclassifying by hand. Return a reason with every classification and show it
on a diagnostics tab.

## 4. Whole-word keyword matching (required)

Substring matching broke real reports: "trial" matched "industrial", "demo"
matched "demolition", "order" matched "border" and "in order to", "report"
matched "reporting", "guide" matched "guidance". Use a matcher that:

- requires a non-letter/digit (or start/end) on both sides;
- treats space, hyphen and underscore as interchangeable inside a keyword
  ("e-book", "ebook", "e book"; "request-a-quote");
- allows a plural on the last word (-s, -es, -y to -ies);
- strips known false phrases first ("in order to").

```ts
const cache = new Map<string, RegExp>();
export function kwMatch(kw: string, text: string): boolean {
  let re = cache.get(kw);
  if (!re) {
    let body = "";
    for (const ch of kw.toLowerCase()) {
      if (ch === " ") body += "[\\s\\-_]+";
      else if (ch === "-") body += "[\\s\\-_]*";
      else body += ch.replace(/[.*+?^${}()|[\]\\]/g, "\\$&");
    }
    body = kw.endsWith("y") ? body.slice(0, -1) + "(?:y|ies)" : body + "(?:s|es)?";
    re = new RegExp("(?<![a-z0-9])" + body + "(?![a-z0-9])");
    cache.set(kw, re);
  }
  return re.test(text.toLowerCase());
}
```

Use the same matcher for stage keywords, exclusions, region names, channel
rules, product/proposition rules and branded search terms.

## 5. Dedupe

- One row per email **across the whole report window** (not per day).
- Keep the highest stage (SQL > MQL > Lead), then the latest date, then the
  earliest built row.
- Rows with a blank email are all kept.
- Each removed row keeps a reason and the kept row's date, stage, source and
  form; show them in a "Removed duplicates" table and the export.
- Before the email dedupe, a cheap row-level check (email + 5-minute bucket)
  stops the same action being added by two paths; and a meeting-link check
  drops a form row that is really the booking page within 3 days of a meeting.
- Events are usually **not** deduped against website rows or each other:
  someone who filled a form and attended a webinar counts twice in "overall".
  Show distinct people beside row counts, and state the choice.
- Re-dating (for example inbound email to its created date) must happen
  **before** the dedupe, or a person can vanish from a window.

## 6. Derived fields

| Field | Rule |
|---|---|
| Lead source (channel) | Ad click ids win (`gclid` Google, `msclkid` Microsoft, LinkedIn tags, `fbclid` Meta), then fixed mechanisms (inbound email, meeting), then the traffic source with Direct minimisation (`regions-and-channels.md`) |
| Source / medium | Latest source, friendly-labelled; first touch = original source |
| Campaign and platform | From source drill-downs; skip placeholders; unresolved into "<Platform> (other)" |
| Region | Stored region, else country (whole word, longest key first), else email domain ending, else form/page hints, else phone prefix |
| Product / proposition | Stored property first value, else whole-word rules over form, page and message, else "Not set"; record which source decided |
| Core / non-core (optional) | Stored property, else product rules |

## 7. Counting

- Leads = rows; MQL+ = MQL or SQL rows; SQL = SQL rows; show distinct people
  where rows can repeat.
- Bands: overall (website + events), digital (website), events and webinars.
- Filter options must include event values, or a source filter silently
  removes events; say which.
- Fiscal-year views that dedupe across the whole year will not match monthly
  reports that dedupe per month. Label it.

## 8. Diagnostics to return

Counts per path, forms crawled, rows before and after dedupe, excluded rows,
classification reasons, and any path that failed. Show them on a diagnostics
tab: they answer most "why is this number different" questions.
