# Help site

The public help site is the static folder `site/`. It contains no secrets.

## Current state

GitHub Pages is not serving this site yet. `docs.hallandhost.co.uk` does not exist in DNS.

## Preview

```bash
python3 -m http.server 8080 --directory site
```

Then open `http://127.0.0.1:8080/`.

## Publish later

1. Push `site/` and `.github/workflows/pages.yml`.
2. In the GitHub repository, open **Settings → Pages** and set the source to **GitHub Actions**.
3. After the workflow succeeds, the site is at the `github.io` address for this repository.
4. To use `docs.hallandhost.co.uk`, add that name as the custom domain in Pages, then add the DNS record Hostinger asks for. Do this only when the owner asks.

Do not put passwords, vault files or backup keys in `site/`.
