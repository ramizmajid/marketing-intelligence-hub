# Social: LinkedIn page, YouTube, Google Business Profile

Reach these through a data connector or the native APIs. Each has its own
traps; read the section before building the report.

## LinkedIn company page (organic)

**Used for:** LinkedIn organic report, brand and visibility, director pack.

| Grain | Fields |
|---|---|
| Day | impressions, clicks, engagements, likes, comments, shares, followers gained (organic and paid), page views, unique page views |
| Current | follower total |
| Demographic bucket (seniority, function, industry, company size, country) | followers (organic breakdown field) |
| Post | posted date, text preview, impressions, engagements |

Gotchas:
- **About 365 days of history.** Clamp every dated query to that limit, say
  when a start was raised, and store daily rows from the first build so
  history grows.
- **Demographic splits are only served at daily grain for a limited window
  (about six months).** Query them month by month and keep the readings;
  never ask for a long range in one call.
- **Some breakdowns ignore the date filter** (lifetime page statistics,
  geography of page views). Label them "lifetime" or "current snapshot".
- **A follower total field can repeat on every demographic row.** Use the
  organic breakdown field or you will report the total ten times over.
- Named job titles and companies exist only on the ads side (audience
  reached by paid campaigns), never for page followers.
- Pin the page id; one login can manage several pages.

## YouTube channel

**Used for:** YouTube report, brand and visibility, lead generation panel.

| Grain | Fields |
|---|---|
| Day x content type (Shorts, long-form, live) | views, engaged views, watch minutes, likes, shares, subscribers gained and lost |
| Video x day | views, watch minutes, likes, comments, shares; title, published date, length, thumbnail |
| Day x traffic source | views, minutes |
| Day x device | views, minutes |
| Country (fixed windows) | views, minutes |
| Age x gender | viewer percentage (last 365 days) |
| Current | subscriber count |

Gotchas:
- **The country report has no date dimension.** Save it for fixed windows
  (last 28, 90, 365 days) and use the window nearest the selected period.
- Never sum pre-aggregated averages (average view duration, average
  percentage viewed); recompute from minutes, views and video length.
- Subscriber counts are rounded for large channels; reconstruct history as
  current count minus net daily gains.
- Impressions and impressions CTR, unique viewers and new vs returning are
  often not available through connectors; say so rather than show zero.
- Comments may only be available per video, not in channel totals.

## Google Business Profile

**Used for:** business profile report, director pack (optional).

| Grain | Fields |
|---|---|
| Day | views on Search and Maps by desktop and mobile; actions: website, phone, directions, messages, bookings |
| Month | search terms with impressions |
| Review | created date, star rating, reply present, reply date (never copy review text unless asked) |
| Current | lifetime average rating and review count |

Gotchas:
- **Data arrives about 3 days late**; end ranges at the last day with data.
- **Search terms are whole months only**; compare whole months.
- History is about 18 months; earlier starts are refused.
- Terms below the privacy threshold read 0: count them, do not list them.
- Branded vs discovery: a term is branded when it names the brand as a whole
  word (list in config).
- Photo and post metrics often return nothing; hide those sections with a note.
