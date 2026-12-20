# hallandhost-mail-infra

Production Infrastructure-as-Code for **Hall and Host** (`hallandhost.co.uk`) self-hosted company email and marketing mail.

This repository (`core-infra` / `hallandhost-mail-infra`) replaces Google Workspace / Microsoft 365 mail seats with:

- OVHcloud VPS (Ubuntu LTS, static IPv4, reverse DNS)
- Stalwart Mail Server (SMTP, submission, IMAP, JMAP, CalDAV/CardDAV, admin)
- Bulwark webmail (JMAP) behind Caddy
- Brevo for **outbound relay of human mail**, plus **transactional** (`em.`) and **marketing** (`news.`) subdomains
- Restic backups to Cloudflare R2 (primary) and Backblaze B2 (secondary)

ONLYOFFICE Cloud is **external**. It is documented, not deployed here.

## Architecture

Full write-up: [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md). Published site: [`docs/GITHUB-PAGES.md`](docs/GITHUB-PAGES.md).

### System context

```mermaid
flowchart TB
  subgraph people [People]
    Staff[Staff]
    Public[Customers and suppliers]
  end

  subgraph edge [hallandhost.co.uk]
    DNS[OVH DNS]
    MX["MX mail.hallandhost.co.uk"]
  end

  subgraph vps [OVHcloud VPS Ubuntu LTS]
    FW[OVH network firewall and UFW]
    Caddy[Caddy automatic TLS]
    Stalwart[Stalwart Mail]
    Bulwark[Bulwark webmail]
    Restic[Restic timers]
  end

  subgraph send [Sending identities]
    Apex["hallandhost.co.uk human mail"]
    Em["em.hallandhost.co.uk transactional"]
    News["news.hallandhost.co.uk marketing"]
  end

  Brevo[Brevo]
  R2[Cloudflare R2]
  B2[Backblaze B2]
  OO[ONLYOFFICE Cloud external]

  Public -->|SMTP| MX
  Staff -->|IMAPS 993 submission 587/465| FW
  Staff -->|HTTPS webmail| Caddy
  DNS --> MX
  MX --> FW
  FW --> Stalwart
  FW --> Caddy
  Caddy --> Stalwart
  Caddy --> Bulwark
  Bulwark -->|JMAP| Stalwart
  Stalwart --> Apex
  Apex -->|relay 587| Brevo
  Em --> Brevo
  News --> Brevo
  Stalwart --> Restic
  Restic --> R2
  Restic --> B2
  OO -.->|must not send as apex| Em
```

### Inbound mail

```mermaid
sequenceDiagram
  participant Remote as Other mail server
  participant DNS as OVH DNS
  participant FW as Firewall
  participant SW as Stalwart
  participant Box as Shared or staff mailbox

  Remote->>DNS: MX lookup hallandhost.co.uk
  DNS-->>Remote: mail.hallandhost.co.uk
  Remote->>FW: TCP 25
  FW->>SW: SMTP inbound
  SW->>SW: SPF DKIM DMARC checks
  SW->>Box: Deliver
```

### Outbound identities

```mermaid
flowchart TB
  Human[Staff or shared mailbox]
  App[Booking or app notification]
  Campaign[Marketing send]
  SW[Stalwart]
  Brevo[Brevo]
  Dest[Recipient MX]

  Human -->|From hallandhost.co.uk| SW
  SW -->|smtp-relay.brevo.com:587| Brevo
  App -->|From em.hallandhost.co.uk| Brevo
  Campaign -->|From news.hallandhost.co.uk| Brevo
  Brevo --> Dest
```

### Backups

```mermaid
flowchart LR
  SW[Stalwart volume]
  Cfg[Compose Caddy DKIM config]
  Pause[Brief pause or vendor snapshot]
  Restic[Restic encrypt]
  R2[R2 primary]
  B2[B2 secondary]
  NewVPS[New VPS]
  Restore[restore.sh]

  SW --> Pause
  Pause --> Restic
  Cfg --> Restic
  Restic --> R2
  Restic --> B2
  R2 --> Restore
  B2 --> Restore
  Restore --> NewVPS
```

## Layout

| Path | Purpose |
|------|---------|
| `terraform/` | OVH + Stalwart providers, modules, prod env |
| `compose/` | Docker Compose, Caddyfile, resource limits |
| `dns/` | DNS/PTR notes; live records live in Terraform |
| `backup/` | Restic scripts, systemd units, restore drill |
| `mail-config/` | Shared mailboxes and aliases as code |
| `docs/` | Architecture, runbook, go-live, compliance, deliverability |
| `site/` | Static GitHub Pages front door |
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
