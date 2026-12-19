# Contributing

Thanks for helping. Improvements from real builds are the most valuable:
a connector gotcha you hit, a metric definition that held up in a board
meeting, a report spec that was missing a case.

## How to contribute

1. Fork the repository and create a branch.
2. Edit files under `skills/marketing-intelligence-platform/`.
3. Keep `SKILL.md` lean (under about 500 lines): workflow and routing only.
   Detail goes in `references/`, one topic per file.
4. If you add a reference file, add it to the router table in `SKILL.md` (and
   to `references/reports/report-catalogue.md` for a report).
5. Open a pull request describing what you changed and why (ideally the real
   situation that taught you it).

## Content rules

- Generic: no company names, people, account or portal ids, internal URLs,
  secrets or env values. Describe the concept and give a mapping hint.
- Tools named as examples within a category, never as the only option.
- Every rule carries its reason.
- Plain English, sentence case, no em or en dashes, no emoji.
- Code snippets are sketches the reader adapts; keep them short and correct.
- Out of scope: ad account write features, ad audits, campaign builders,
  keyword research.

## Checks before opening a pull request

- Frontmatter is valid YAML; `name` matches the folder; `description` is 1
  to 500 characters.
- No em or en dashes: `LC_ALL=C.UTF-8 grep -rnP "\x{2013}|\x{2014}" .` returns nothing.
- Links between reference files resolve.
- Version bumped where needed (see `AGENTS.md`), with a line in `VERSIONS.md`.
