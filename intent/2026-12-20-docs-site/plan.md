# Plan: architecture diagrams and docs site (from intent.md 2026-12-20)
Status: accepted.

## Files that change
README.md, docs/ARCHITECTURE.md, docs/README.md, docs/GITHUB-PAGES.md, docs/SDLC.md, site/*, .github/workflows/pages.yml

## Order of work
1. Write mermaid diagrams.
2. Build the static site and Pages workflow.
3. Link everything from README and docs/README.md.

## Risks
GitHub Pages stays unpublished until an admin enables it.

## Proof
Open README mermaid on GitHub. Open `site/index.html` locally. Confirm the workflow has no terraform apply step.
