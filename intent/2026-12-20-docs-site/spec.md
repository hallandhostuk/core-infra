# Spec: architecture diagrams and docs site
From: intent.md (Hall and Host platform, 2026-12-20). Status: accepted.
Skills applied: secrets-hygiene, mail-infra-safety.

Human authorised this documentation change in the 2026-12-20 session.

## Requirements
- R1. README contains mermaid diagrams for system context, inbound mail, outbound identities, and backups.
- R2. `docs/ARCHITECTURE.md` uses the same diagrams and stays the markdown source of truth.
- R3. A static site in `site/` presents architecture, mail flows, operations, and doc links.
- R4. The site includes a layered visual of the stack that does not invent components.
- R5. A GitHub Actions workflow can publish `site/` to GitHub Pages. It does not apply Terraform.
- R6. Setup notes live in `docs/GITHUB-PAGES.md`.

## Design
- Mermaid in README and ARCHITECTURE.
- `site/` HTML/CSS, mermaid.js from a CDN on Pages only.
- Workflow: `.github/workflows/pages.yml`.

## How each constraint in the intent is met
| Constraint | Met by |
| :---- | :---- |
| Match real design | R1, R4 |
| No secrets | Static docs only |
| No invented hosts | Existing hallandhost.co.uk names |

## Open questions from the intent
None.

## Areas of concern
1. GitHub Pages must be enabled by a repo admin (Settings → Pages → GitHub Actions). Owner: platform.
