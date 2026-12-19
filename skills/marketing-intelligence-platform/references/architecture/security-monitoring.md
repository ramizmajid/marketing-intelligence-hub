# Security monitoring

An admin-only `/admin/security` page that records who signs in, from where,
what they are refused and what they download, raises alerts, and sends them
immediately.

## What is recorded

One row per event in `security_events` (type, severity, user id and email,
IP, country and city from the host's geo headers, user agent, route, short
detail, small metadata object). Never stored: passwords, tokens, cookie
values, API keys, share-link tokens; drop metadata keys that look like
secrets before insert.

| Event | When |
|---|---|
| Signed in / failed sign-in / sign-in blocked / sign-in refused | Login route |
| Signed out | Logout route |
| Invalid session cookie | Bad signature (warning) or expired (info) |
| Session used | At most once an hour per user, IP and country |
| Unauthenticated API call | An API route with no session (not auth routes) |
| Access denied | Any role refusal, including report access in the proxy |
| Export or download | Every CSV, HTML, PDF/print, table export |
| Share link created / revoked | If you build share links |
| User created / changed / deactivated / deleted | Admin users page |
| All sessions revoked | The revoke button |
| Bot or AI agent visit | Non-browser user agent with no session (throttled rows) |
| Automation using a session | Script/headless user agent with a valid cookie |
| Session API calls (batch) | Every N API calls by one session |

Record **after** the response (`after()` in route handlers, `waitUntil()` in
the proxy) so monitoring never slows or breaks a request.

## Detection rules (pure functions with tests; thresholds in one config)

| Rule | Fires when | Severity |
|---|---|---|
| Failed sign-ins from one IP | 5+ in 15 minutes | Warning |
| Failed sign-ins for one account | 5+ in 15 minutes, any IPs | Warning |
| New country for a user | First sign-in from that country in 90 days | Warning |
| Outside usual countries | Activity from a country not in the configured list | Warning |
| Admin on a new device | Browser + OS not seen in 90 days | Warning |
| Bulk export | 10+ exports or 5+ different reports in 30 minutes | Warning |
| Access-denied burst | 10 refusals in 15 minutes | Warning |
| Unauthenticated burst | 10+ routes or 60 calls with no session in 15 minutes | Warning |
| Tampered session | Signature check fails | Warning |
| Role change to admin | Created as or changed to admin | Critical |
| Disabled or unknown user signs in | Correct password, inactive or missing profile | Critical |
| Two countries within an hour | One account active from two countries in 60 minutes | Critical |
| Automation using a session | Script or headless client with a valid cookie | Critical |
| Very high request rate | 120+ API calls in 5 minutes by one session | Warning |
| Bot probing | 20+ paths from one IP in 10 minutes | Warning |

Alerts dedupe on a key (rule + subject + window) so one incident sends once.

## Bots and AI agents

Classify user agents: AI crawler, search crawler, script (curl, python
requests, axios...), headless browser, no user agent, other bot, browser.
Record non-browsers in throttled rows (one per IP, class, agent and area per
5 minutes, with a count). Optional blocking (off by default) returns 403 to AI
crawlers, scripts and headless browsers **without** a valid session; never
block signed-in users, cron calls (cron user agent or bearer), or sign-in
routes. Add `robots.txt` disallow-all, an `X-Robots-Tag: noindex, nofollow`
header and a robots meta tag: it is an internal app.

State the limit on the page: an agentic browser driven by a signed-in person
sends their real browser user agent and cookie; only speed and volume rules
can catch it.

## Alerts

- Immediate: email (any transactional email API) and/or a chat webhook
  (Teams, Slack) for warning and above.
- Daily digest cron: summary of the last 24 hours, sent only when something
  reached warning (or always, by env flag).
- Recipients from env; the page shows "where alerts go".

## Page

Filters by type, severity, user, date. Sections: alerts, sign-ins map or
country table, refusals, downloads, bots and AI agents table, admin changes.
A **Revoke all sessions** button sets the stamp that invalidates every
cookie issued before it.
