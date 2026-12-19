# Money and FX

## Why

CRM "home currency" amounts are frequently the deal-currency number copied
across at rate 1.0. In one real portal most non-home-currency deals carried
an unconverted copy, so a deal of 75,903 in a foreign currency showed as
75,903 in the home currency. Convert yourself.

## The FX module (`lib/fx/`)

- **Rates**: home currency per unit of each currency.
  - Daily reference rates (ECB via frankfurter.dev is free, no key, every
    business day since 1999).
  - Defaults in code for when the fetch fails.
  - Env override (`FX_RATES_OVERRIDE` JSON) wins over both.
- **Historical rates** for uploads and per-deal accuracy: rate for the deal's
  date (created or closed, state which), weekend and holiday dates resolve to
  the previous business day (look back up to about 10 days, then report an
  error). A past day's rate never changes: cache it in a table and fetch at
  most once.
- **Use the CRM's own converted figure only when plausible**: within a
  tolerance (for example 12%) of the reference rate and not equal to the
  original amount. Otherwise convert at the rate table.
- Store per deal: original amount, original currency, rate used, rate date,
  converted amount.

## Money hover

Every home-currency figure derived from foreign-currency deals is wrapped in
a `MoneyHover` component:

- one deal: original amount and currency, rate and rate date;
- a total: the top three currencies with their shares;
- sales office currency where relevant.

## Display

- Big numbers compact from 10,000 (see `design/components.md`), currency
  symbol in front, sign before the symbol (-12.3K with currency).
- Exports carry exact figures.

## Caveats to print

- One rate per currency as of the build (unless per-deal historical) is an
  approximation of the close-day rate.
- Ad spend: confirm whether the connector returned converted spend.
- Hand-entered costs are in the home currency unless a currency column exists.
