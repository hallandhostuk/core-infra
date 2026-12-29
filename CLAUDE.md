# hallandhost-mail-infra

This repository holds the public help site and the earlier OVH design. Live mail for `hallandhost.com` is deployed from `hallandhost-mail`. Do not apply the Terraform, Compose or restic files here to the live Bluehost server. Follow `AGENTS.md`, `README.md` and `docs/ARCHITECTURE.md`.

## Commands

- Format: `terraform fmt -recursive terraform`
- Validate: `cd terraform/envs/prod && terraform init -backend=false && terraform validate`
- Lint: `tflint --recursive` (from `terraform/`)
- Compose check: `docker compose -f compose/docker-compose.yml --env-file compose/.env.example config`
- DNS check (read-only): `./scripts/check-dns.sh`
- Port check (read-only): `MAIL_HOST=mail.hallandhost.co.uk ./scripts/check-ports.sh`

Healthy validate ends with `Success! The configuration is valid.` CI must never apply.

## Layout

- `intent/` — SDLC artifacts
- `terraform/` — OVH + Stalwart modules, `envs/prod`
- `compose/` — Stalwart, Bulwark, Caddy
- `dns/`, `backup/`, `mail-config/`, `scripts/`, `docs/`, `agents/`

## Conventions

- Placeholders only (`REPLACE_WITH_…`). No real secrets.
- Provider or product options that are not confirmed stay `TODO: verify against current docs`.
- Modules stay reusable: `domain`, mailbox list, `em` / `news` subdomains are variables.
- Shared mailboxes: enquiries, bookings, support, accounts, hello, postmaster, abuse, dmarc, privacy.

## Things agents get wrong

- Do not `terraform apply` or open production firewall holes.
- Do not put DKIM private keys or restic passwords in the repo.
- Do not collapse `em.` / `news.` onto the apex domain.
- Do not implement `agents/` runtime until that change has an accepted spec and plan.
- Stalwart and OVH resource names in this scaffold are unverified — do not “fix” them by guessing.
