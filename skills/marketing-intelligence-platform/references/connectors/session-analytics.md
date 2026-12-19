# Session analytics

Examples: Microsoft Clarity, Hotjar, FullStory.

## Used for

An optional behaviour report (rage clicks, dead clicks, quick backs, scroll
depth, JavaScript errors by page and device), and context on landing pages
in web analytics.

## Data it must supply

| Grain | Fields |
|---|---|
| Day x page x device (x country where offered) | sessions, users, rage clicks, dead clicks, quick backs, excessive scrolling, scroll depth, script errors, engagement time |

## Connection

Export API with a project token server-side.

## Gotchas

- **Tight daily call quotas** (Clarity's data export allows about 10 calls a
  day, each covering only the last few days). Run once a day, spend the calls
  deliberately (for example 5 dimensions), and store every day in a table:
  missed days cannot be fetched later.
- Dimensions per call are limited; plan which splits matter.
- Session recordings stay in the vendor tool; link out, never copy.
