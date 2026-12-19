# Events and webinars ROI

**Purpose.** Events from attendee to revenue: leads, stages, sales leads,
attributed and influenced deals, cost and ROI per event and type.
**Audience / level.** Events team; viewer; limited role gets summaries only.

## Scope and filters
Events **held** in the period (start date), outcomes whenever they happened.
Filters: dates, event (multi), event type (multi), region by where held
(default) or by attendee.

## Figures
| Figure | Definition |
|---|---|
| Events run | Events held, empty duplicates dropped |
| Event leads | Attendee rows, one per person per event (exclusions, email required); distinct people beside |
| MQL, SQL | Lifecycle ever reached, as of today |
| Sales leads | Leads object records tied to an event by event name, else by origin "events" and the contact attended on or before the lead's creation; unmatched counted |
| Funnel | Attendees, sales leads, then lead stages, then associated deal |
| Attributed deals | Deal associated with an event's sales lead, or with an attendee and created within 180 days after the event or open on the day of it; counted once in totals |
| Pipeline, won | Attributed deal value; won closed won; home currency with money hover |
| Influenced | Influence snapshot's events channel matched by event name |
| Share of company revenue | Event won / company won in the period (a size comparison, not a slice) |
| Cost | Event cost property in its currency, converted; blank = "cost not recorded yet" |
| Cost per lead/MQL/SQL | Only events with a cost, both sides |
| Event ROI | (attributed won - cost) / cost; pipeline ROI likewise; n/a without cost |
| Narrative | Deterministic sentences |

Event type groups from one mapping (webinars, hosted events, type not set).

## Data sources
CRM events and attendees (shared loader with the lead engine), leads object,
revenue, marketing pipeline and influence snapshots. CRM figures only; ad
figures stay in paid media.

## Edge cases
Renamed events break name matches; lifecycle stages keep rising; leads object
history starts late; by-attendee view compares a whole cost with part of its
outcomes (say so).

## Acceptance
Event leads equal the lead explorer's event rows for the same window.
