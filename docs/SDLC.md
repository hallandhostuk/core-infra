# AI-native SDLC in this repo

This project uses Anthropic’s [AI-native SDLC playbook](https://claude.com/resources/articles/the-ai-native-sdlc-playbook): a loop of committed artifacts, with humans at the gates.

## Stages

| Stage | Artifact | Human gate |
|-------|----------|------------|
| Plan | `intent.md` | Product owner accepts or closes |
| Design | `spec.md` beside the intent | Product owner + policy owners resolve flagged concerns |
| Build | `plan.md`, then the diff | Engineer / tech lead accepts the plan |
| Test | Validate output, restore-drill evidence | Proof attached to the change |
| Deploy | PR + `REVIEW.md` findings | Code owner. Production apply is always human |
| Maintain | Incident → new `intent.md` | Operator |

## How to start a change

1. Copy `intent/templates/` into `intent/<yyyy-mm-dd>-<slug>/`.
2. Write `intent.md` in the originator’s terms. Status: `draft`.
3. Product owner sets status to `accepted` (or closes it).
4. Write `spec.md` from the accepted intent. Apply the skills. Flag concerns with named owners.
5. Resolve concerns. Product owner sets spec status to `accepted`.
6. Write `plan.md` (files, order, risks, proof). Engineer accepts it.
7. Implement. If the work departs from the plan, update `plan.md` in the same change.
8. Review against `REVIEW.md`. Ship only after the gate.

## Current changes

| Folder | Intent | Spec | Plan |
|--------|--------|------|------|
| `intent/2026-12-20-mail-platform/` | accepted | ready for review | scaffold recorded; apply not authorised |
| `intent/2026-12-20-mail-agents/` | accepted for design | ready for review | not started (design only) |
| `intent/2026-12-20-go-live/` | draft | — | — |
| `intent/2026-12-20-docs-site/` | accepted | accepted | accepted |

## What this install does not do

It does not add a third-party SDLC CLI, dashboard, or auto-apply pipeline. CI stays validate-only (`.github/workflows/validate.yml`).
