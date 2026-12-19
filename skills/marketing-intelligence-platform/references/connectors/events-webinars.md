# Events and webinars

Examples: CRM marketing events objects, events apps that write custom
objects into the CRM, Zoom Webinars, ON24, Livestorm, Eventbrite, badge
scanning apps.

## Used for

Events and webinars ROI report, lead explorer (event attendees as leads),
lead generation (conference and webinar channels), home origin groups.

## Data it must supply

| Grain | Fields |
|---|---|
| Event | id, name, type (webinar, virtual, conference, tradeshow, workshop...), start date, country, region, cost, cost currency, registrations and attendee rollups |
| Attendee link | event id, contact id, association label or participation state (registered, attended, no-show, badge scan, cancelled) |
| Contact (joined) | email, lifecycle stage and stage dates, region, country, product interest, origin |

## Connection

Prefer reading events where the CRM already holds them (one place for
attendees and contacts). For standalone platforms, sync attendees into the
CRM first, or pull registrants by API and match by email.

## Rules

- An event counts when its **start date** is in the window (state the time
  zone; events often use UTC while web data uses local time).
- One row per attendee per event. Decide and state whether registrants who
  did not attend count (webinar no-shows).
- Webinar vs event comes from one type mapping (`EVENT_TYPE_GROUPS`), e.g.
  Webinar/Virtual = webinars, everything else = hosted events, blank = type
  not set.
- Drop cancelled events and cancelled participations; drop an empty
  duplicate of the same event recorded in two systems within 24 hours.
- Apply the same exclusions as website leads, plus contacts with no email.
- Cost: a blank cost is "cost not recorded yet", never zero; cost ratios use
  only events with a cost on both sides.

## Gotchas

- Matching sales leads or influence touches to events by **name** breaks when
  an event is renamed; show unmatched counts.
- Event stages taken from lifecycle "as of today" keep rising for old events.
- Event region by where the event was held differs from region by attendee;
  offer both and explain cost ratios under the attendee view.
