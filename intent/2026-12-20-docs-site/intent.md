# Intent: architecture diagrams and docs site
Author: Hall and Host platform. Status: accepted.
Date: 2026-12-20

## Problem
The architecture lived in one dense mermaid block. Readers of the README could not see inbound mail, outbound identity split, or backup restore as separate pictures. There was no GitHub Pages site for the same material.

## Proposed outcome
The README and architecture doc show clear mermaid diagrams. A static GitHub Pages site presents the same architecture, including a layered visual of the stack. No production apply.

## Affected users and systems
Operators, future client stacks, GitHub Pages.

## Constraints
Diagrams must match the real design: apex vs `em.` vs `news.`, Caddy TLS, restic to R2 and B2, agents design-only. No secrets. No invented hostnames beyond those already in the repo.

## Open questions
None for this documentation change.
