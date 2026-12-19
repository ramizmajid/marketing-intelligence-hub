# Data connector or marketing data warehouse

One API key that reaches many sources (ad platforms, web analytics, search
console, social, business profile, video). Saves building and maintaining a
dozen OAuth integrations.

Examples: Supermetrics, Funnel, Windsor.ai, Fivetran, Coupler.io, Improvado,
Airbyte, or a warehouse (BigQuery, Snowflake) fed by one of them. "Native
APIs" is a valid choice too: more work, fewer moving parts.

## What it supplies

| Source through the connector | Grain the platform asks for |
|---|---|
| Ad platforms | Day x campaign; day x campaign x country; spend in home currency |
| Web analytics | Day x channel; day x source; day x country; day x landing page |
| Search console | Day x country; query; page; branded vs non-branded |
| LinkedIn page | Day (engagement, followers, page views); demographics month by month |
| YouTube | Day x content type; video x day; country for fixed windows |
| Business profile | Day (views, actions); month (search terms); reviews |
| Bing Webmaster | Day (rank and traffic stats) |

## Connection patterns

- **Query API** with the API key server-side: each request names a data
  source id, account ids, fields, date range and sometimes a report type
  and the login the connector holds that account under. Keep all of them in
  config/env with documented placeholders.
- **Warehouse pull**: the connector lands tables; the app queries them with a
  read-only service account.
- **MCP server** (several connectors offer one): excellent for discovering
  fields and accounts with an AI assistant before you write the query. Do not
  make the app depend on an interactive MCP session.

## Gotchas

- **One login, many accounts.** The same login often carries unrelated
  accounts. Pin account ids; never "all accounts" unless that is intended.
- **Report types cannot be mixed.** Asking for fields from two report types in
  one query returns "invalid fields" rather than a clear error. Group fields
  by report type in config.
- **Some report types ignore the date range** (lifetime statistics). Test with
  a 2-day and a 45-day window; if the numbers match, label the figure as
  lifetime.
- **A field can repeat the total on every row of a breakdown** (for example a
  follower count returned on every demographic bucket). Use the breakdown
  field, not the total, or you will report the total many times over.
- **Settings the raw API rejects**: some connector UIs accept options the raw
  API refuses. Start from the minimal request.
- **Authentication drift.** If the login that holds a source is removed or
  renamed, every query fails with an authentication message. Keep the login in
  env so it can be changed without a deploy of code.
- **Two API base paths.** Some connectors have an older and a newer endpoint
  with different field vocabularies. Choose one per source and document it.
- **Quotas.** Connectors meter queries or rows. Batch by month, cache daily,
  and avoid per-page-load queries.
- **Country splits are not available everywhere.** Campaign x country works on
  some ad platforms and is unusable on others. Apportion by monthly country
  shape where needed and say so.

## Caching and rate limits

Build daily snapshots; split long ranges into monthly chunks; retry with
backoff on quota errors; record per-source warnings.
