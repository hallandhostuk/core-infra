# hallandhost-mail-infra

Production Infrastructure-as-Code for **Hall and Host** (`hallandhost.co.uk`) self-hosted company email and marketing mail.

This repository (`core-infra` / `hallandhost-mail-infra`) replaces Google Workspace / Microsoft 365 mail seats with:

- OVHcloud VPS (Ubuntu LTS, static IPv4, reverse DNS)
- Stalwart Mail Server (SMTP, submission, IMAP, JMAP, CalDAV/CardDAV, admin)
- Bulwark webmail (JMAP) behind Caddy
- Brevo for **outbound relay of human mail**, plus **transactional** (`em.`) and **marketing** (`news.`) subdomains
- Restic backups to Cloudflare R2 (primary) and Backblaze B2 (secondary)

ONLYOFFICE Cloud is **external**. It is documented, not deployed here.

## Layout

| Path | Purpose |
|------|---------|
| `terraform/` | OVH + Stalwart providers, modules, prod env |
| `compose/` | Docker Compose, Caddyfile, resource limits |
| `dns/` | DNS/PTR notes; live records live in Terraform |
| `backup/` | Restic scripts, systemd units, restore drill |
| `mail-config/` | Shared mailboxes and aliases as code |
| `docs/` | Architecture, runbook, go-live, compliance, deliverability |
| `scripts/` | VPS bootstrap and DNS/port checks |
| `agents/` | Design-only (no agent code yet) |
| `intent/` | AI-native SDLC artifacts (`intent.md`, `spec.md`, `plan.md`) |
| `AGENTS.md` / `CLAUDE.md` | Agent operating rules |

## How we work

This repo follows the AI-native SDLC playbook. Read `docs/SDLC.md`. New work starts as `intent.md`, then `spec.md`, then `plan.md`. Humans accept each gate. Agents do not `terraform apply`.

## Secrets

Never commit `.env`, `*.tfvars`, restic keys, DKIM private keys, or API tokens. Copy:

- `terraform/terraform.tfvars.example` → `terraform/envs/prod/terraform.tfvars`
- `compose/.env.example` → `compose/.env`
- `backup/env.example` → `/etc/hallandhost-mail/backup.env` on the VPS

Store values in a password manager (1Password / Bitwarden / Vaultwarden). See `docs/README.md`.

## Do not apply blindly

`terraform apply` is **not** run from CI. First-deploy sequence is in the repository root response / `docs/GO-LIVE-CHECKLIST.md`.

Several provider resource names and Stalwart options are marked `TODO: verify against current docs`. Confirm those before apply.
