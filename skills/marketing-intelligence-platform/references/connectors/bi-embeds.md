# BI embeds

Examples: Looker Studio, Power BI, Tableau, CRM dashboards (for example
Dynamics 365 or HubSpot dashboards).

## Used for

The portal: existing reports listed beside native ones, with search,
favourites, health and staleness. See `reports/embedded-bi-portal.md`.

## Registry entry (`data/reports.json`)

`id`, `title`, `fullTitle`, `group`, `icon` (icon class string), `url`,
`type` (embedded app or external report), `access` (who needs what sign-in),
`status`, `lastUpdated`, `tags`, `description`, `notes`, `aliases`,
`categoryOrder`.

## Rules

- Never hard-code report URLs or metadata in components.
- Iframe load timeout (15 seconds), then show "did not load" with an "open in
  new tab" link; record health per report in `localStorage`.
- Reports that need their own sign-in (Power BI, CRM dashboards) show a note:
  "you need an active session in <tool>".
- External (non-embeddable) reports open in a new tab with a warning note.
- Stale = `lastUpdated` older than a threshold (default 120 days); show a
  badge.
- Deep link with `?report=<id>`.
- Report access settings apply to embedded entries too (hidden from lists;
  the embed's own permissions still protect the data).
