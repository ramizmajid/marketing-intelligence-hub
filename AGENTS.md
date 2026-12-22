# AGENTS.md

Instructions for AI coding agents (OpenAI Codex, Jules, Amp, Aider and any
agent that reads AGENTS.md).

## What this repository is

A single Agent Skill, `marketing-intelligence-platform`, that teaches an AI
assistant to build an internal marketing intelligence platform (a signed-in
dashboard joining CRM, ads, web, search, SEO, social, email, events and
revenue data into native reports plus embedded BI).

The canonical content is:

- `skills/marketing-intelligence-platform/SKILL.md` (workflow and router)
- `skills/marketing-intelligence-platform/references/` (loaded on demand)

Every other instruction file in this repo (`CLAUDE.md`, `GEMINI.md`,
`.cursor/rules/`, `.github/copilot-instructions.md`, `.windsurfrules`) is a
thin adapter pointing here. Do not duplicate content into them.

## When a user asks you to build or extend a marketing dashboard

1. Read `skills/marketing-intelligence-platform/SKILL.md` in full.
2. Run the intake in `references/intake-questionnaire.md` unless the user's
   project already has `docs/company-profile.md`.
3. Follow `references/build-plan.md` one phase at a time.
4. Load only the reference files the current step needs (the router table in
   SKILL.md says which).
5. Respect the scope: reporting only; no ad account writes, ad audits,
   campaign builders or keyword research.

## Maintaining this repository

- Skills are content only; no build step.
- Frontmatter: `name` equals the folder name (lowercase, hyphens, 1 to 64
  characters); `description` 1 to 500 characters.
- Keep SKILL.md under about 500 lines; put detail in `references/`.
- Plain English, sentence case, no em or en dashes, no emoji.
- Never add company-specific names, account ids, URLs or secrets: describe
  the concept and say "map to your CRM's equivalent".
- Version: bump `metadata.version` in SKILL.md and the version in
  `.claude-plugin/*.json`, `.codex-plugin/plugin.json`,
  `.cursor-plugin/plugin.json`; add a line to
  `VERSIONS.md`.
