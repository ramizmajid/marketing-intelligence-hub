# Report access and menus

Admins decide, without a code change, who can open each report and how the
sidebar is organised.

## Report registry

`lib/access/registry.ts` derives one entry per report from `data/reports.json`
(embedded) plus the native report list: `id`, `title`, page path prefix, API
prefixes, default level. API prefixes default to `/api/<route>`; extra shared
APIs go in an `EXTRA_API_PREFIXES` map.

## Levels

`admin` (admin only), `editor` (editor and above), `viewer` (viewer and
above), `everyone` (includes limited), `hidden` (listed for nobody; admins
can still preview).

- **The saved setting is authoritative for viewing.** Any report can be set
  to any level.
- **Defaults apply only while nothing is saved.** New reports default to
  admin only. If you add this to an existing app, keep a frozen list of the
  reports that existed before so they keep their old default (never add to
  that list).
- Admin pages (`/admin/*`) are always admin only and not on the access page.
- Hard-coded role checks remain only for **actions**: writes, uploads, edits,
  cron triggers, rebuilds, limited-role stripping.

## Enforcement

- The proxy (middleware) matches the request path against page and API
  prefixes, reads the cached setting (30 seconds per server is fine), and
  returns 401 without a session or 403 below the level, recording the
  refusal with `source: report_access`.
- Each report layout and read API also calls `canViewReport` (defence in
  depth; also covers direct server calls).
- A shared API is open to anyone who can open any report that uses it.
- The sidebar, search, home, favourites, recent and compare views list only
  what the person may open.

## Storage

Two tables (`templates/sql/002-report-access-and-menus.sql`):

- `report_access`: one row per report an admin has set (report id, level,
  updated by, updated at).
- `menu_layout`: one row holding the menus, submenus and report order as JSON.

Until the migration runs, defaults apply and both admin pages show a banner.

## Menu editor (`/admin/menu`)

- Create, rename, reorder and delete menus and submenus; move reports
  between them; a submenu can move to another menu.
- Drag and drop by a grip handle **and** keyboard equivalents (arrow buttons,
  "Move to" list), announced to screen readers.
- Names validated: not empty, unique among siblings.
- Menu edits are pure functions (`lib/access/menu-edit.ts`) shared by drag and
  drop and the buttons; test them.
- Deleting a menu moves its reports to "Unsorted" rather than losing them.

## Autosave (both pages)

- `lib/admin/autosave.ts`: menus debounced about 800 ms, access saves at once.
- Last write wins. A `SaveStatus` indicator shows Saving, Saved, Failed.
- On a failed save, re-read what is saved, show it, and offer Retry.
