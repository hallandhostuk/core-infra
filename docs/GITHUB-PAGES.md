# GitHub Pages

The public documentation site is the static folder `site/`. It contains no secrets.

## Publish

1. Push `site/` and `.github/workflows/pages.yml` to the default branch.
2. In the GitHub repository: **Settings → Pages**.
3. Set **Source** to **GitHub Actions**.
4. Run the **GitHub Pages** workflow, or push a change under `site/`.
5. Open the URL shown on the workflow run (`github-pages` environment).

The workflow only uploads `site/`. It does not run Terraform.

## Local preview

```bash
python3 -m http.server 8080 --directory site
```

Then open `http://127.0.0.1:8080/`. Mermaid loads from the jsDelivr CDN.

## Edit rules

- Keep diagrams aligned with `docs/ARCHITECTURE.md`.
- Document links in `site/docs.html` point at `hallandhostuk/core-infra`.
- Do not add tfvars, `.env`, or backup credentials to `site/`.
