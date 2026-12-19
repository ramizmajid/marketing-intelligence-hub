# Embedded BI portal

**Purpose.** List existing BI and CRM reports beside native ones so people
have one place to look.
**Audience / level.** Per entry (report access settings apply).

## Features
- Sidebar groups and order from `data/navigation.json` (`groupOrder`,
  `groupMeta`), overridden by the admin menu editor.
- Report viewer `app/report/[id]`: iframe, 15-second load timeout, then "did
  not load" with open-in-new-tab; health per report stored in `localStorage`
  (versioned key).
- Meta panel: description, notes, owner team, access needed (for example an
  active CRM session), last updated, tags.
- Stale badge when `lastUpdated` is older than 120 days (configurable).
- Search with aliases (`data/compare-and-search.json`: `searchAliases`), compare
  two reports side by side (`comparePresets`), favourites, recent.
- Deep link `?report=<id>`.
- Release notes (`data/release-notes.json`) with a "new" badge until seen.

## Data
`data/reports.json` (see `connectors/bi-embeds.md`). Never hard-code report
URLs or metadata in components.

## Edge cases
Embeds needing their own sign-in show a note; external reports open in a new
tab with a warning; hidden entries are listed for nobody.

## Acceptance
Every entry loads or shows a clear failure state within 15 seconds.
