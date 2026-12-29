# Hall & Host mail

This repository holds the public help site for Hall & Host mail, and the earlier infrastructure design.

## What is live

Company mail for `hallandhost.com` is deployed from the private `hallandhost-mail` repository. That service uses:

- one Bluehost VPS running Rocky Linux 10
- Stalwart, Bulwark webmail and Caddy
- Brevo for mail to other companies
- Cloudflare R2 for message bodies and nightly backups

Read [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md).

The live addresses are:

- Webmail: https://webmail.hallandhost.com
- Server name: `mail.hallandhost.com`

`hallandhost.co.uk` is the company website. Mail for that domain is not switched on.

## Help site

The `site/` folder is a static help site for people who use the mailbox.

```bash
python3 -m http.server 8080 --directory site
```

Publishing is described in [docs/GITHUB-PAGES.md](docs/GITHUB-PAGES.md). `docs.hallandhost.co.uk` is not set up yet.

## Earlier design

`terraform/`, `compose/`, `backup/` and the older runbooks describe a planned OVH, Ubuntu, Terraform and restic platform for `hallandhost.co.uk`. Do not apply that design to the live server.
