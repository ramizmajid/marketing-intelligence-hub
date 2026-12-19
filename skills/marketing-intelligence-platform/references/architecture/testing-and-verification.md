# Testing and verification

## What to test (Vitest)

Test pure logic exhaustively; do not unit test fetchers against live APIs.

| Area | Tests |
|---|---|
| Lead engine | Fixture rows for every stage rule, exclusion, dedupe tie-break, keyword edge case ("industrial" is not "trial") |
| Keyword matcher | Word boundaries, hyphen/space/underscore variants, plurals, `-y` to `-ies` |
| Regions | Every mapped country, longest key first ("Russian Federation" is not "US"), unknown to Other |
| Channels and origins | Click ids win, Direct minimisation, origin groups add up to the total |
| FX | Home-currency copy detection, tolerance band, override precedence, missing rate |
| Periods | Fiscal year boundaries, previous period, same period last year (29 Feb), month to date like for like, pro-rated plan |
| Number format | 9,999 full, 10,000 to 10K, 999,999 to 1M, negatives with currency |
| Report models | Each `model.ts`: totals, comparisons, "Not available" paths, limited-role strip |
| Access | Registry derivation, level comparisons, menu edit functions |
| Security rules | Each detection rule at, below and above threshold |
| Design adoption | A test listing every themed report and asserting its layout imports the tokens and theme |

Snapshot shape tests: a stored example snapshot per version parses with the
current reader (or triggers rebuild).

If a rule exists in two languages, keep one fixture file (JSON) and run both
implementations against it (for example `python -I scripts/check_rules.py`
and `vitest`).

## Verification per report (before calling it done)

1. **Reconcile** one closed period against the source tool. Write the
   numbers and any explained differences in the PR (time zone, exclusions,
   dedupe, withheld rows).
2. **Fail soft**: break one source on a preview; only its section shows
   "Not available" with the reason.
3. **Roles**: limited sees no names, ids or CSV; viewer below the level gets
   403 from page and API.
4. **Exports**: CSV contains every row of paginated tables and exact (not
   compact) numbers; HTML file opens offline; PDF prints cleanly.
5. **Comparisons**: a window before a source's data starts shows "Not
   available" or "Partial", never zero.
6. **Accessibility**: keyboard through filters and tables; charts have a text
   summary; contrast passes.
7. **Mobile**: tables stack as cards below about 860 px.

## Commands

```bash
npm run type-check
npm run lint
npx vitest run
npx vitest run lib/<area>
```
