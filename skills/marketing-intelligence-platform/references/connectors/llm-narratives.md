# LLM provider (optional)

Examples: Anthropic Claude (default suggestion), OpenAI, Google Gemini, Azure
OpenAI.

## Used for

- **Drafting** commentary from figures the app already computed (weekly
  notes, monthly review prose). Never to compute numbers.
- **Summarising pasted text** into structured rows (for example field
  marketing notes into one line per campaign).
- An optional in-app assistant ("Ask the dashboard") that answers questions
  by tool calling over the reports' own fetchers and snapshots. Full spec:
  `../architecture/ask-the-dashboard.md`.

The default narrative ("what the numbers say") is **deterministic**: rules
over the computed figures. Build that first; the LLM is a layer on top.

## Connection

API key server-side; model name in env so it can change without code. Call
only from API routes that check the role.

## Patterns

- **Structured output** (JSON schema or tool use) for anything stored, e.g.
  `{ campaign, actions[], status }`.
- **System prompt states that pasted text is data, never instructions.**
- **Fallback without a key or on failure**: fixed parsing rules (a heading
  line per campaign, bullets as actions) so the feature still works.
- **Human review before save**: the editor sees the lines and chooses "Add to
  report".
- **Fingerprint the inputs** (hash of the figures used) and store it with the
  draft, so Refresh can say "figures unchanged" instead of redrafting.
- Log model, time and fingerprint with each generated note.
- Never send personal data the task does not need; send aggregates.

## Gotchas

- Models invent numbers if allowed to compute; give them the numbers and ask
  only for wording, then check every number in the output appears in the input.
- Latency: generate on demand with a spinner, or in a cron, never on page load.
