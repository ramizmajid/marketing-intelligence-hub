# Email and marketing automation

Examples: the CRM's own email tool, Mailchimp, Klaviyo, Marketo, Account
Engagement (Pardot), Brevo.

## Used for

Email insights report, brand and visibility (email reach), lead generation
(email engagement), director pack.

## Data it must supply

| Grain | Fields |
|---|---|
| Email (send) | id, name, subject, type (batch, automated, autoresponder), publish/send date, sent, delivered, bounces, opens, clicks, unsubscribes |
| Email x recipient region (optional) | sent, delivered, opens, clicks, built from recipient events joined to the contact's region |
| Campaign | name, emails in it |

## Connection

CRM email statistics API, or the ESP's reporting API with an API key. Per
region counts usually need an event export (per recipient events) joined to
the contact's market/country: run it as its own daily job for emails sent in
the last 30 days plus a back-fill batch, stored in a table.

## Definitions

- Open rate = opens / delivered; click rate = clicks / delivered; click to
  open = clicks / opens. State the denominator on the page.
- Group by publish date.
- Leave out autoresponders and unsent drafts from campaign reporting.

## Gotchas

- **Opens include machine opens** (mail privacy protection, security
  scanners). Treat opens as directional; prefer clicks for decisions.
- Counters on the email object and event exports can disagree slightly.
- Some tools import contacts from other ESPs with a source token in a field;
  do not confuse an import tag with a campaign.
