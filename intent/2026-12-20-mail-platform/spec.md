# Spec: company mail platform
From: intent.md (Hall and Host platform, 2026-12-20). Status: ready for product owner review.
Skills applied: secrets-hygiene, mail-infra-safety, uk-compliance.

This spec describes the repository as scaffolded. Production apply and MX cutover are out of scope until the concerns below are closed and a human authorises deploy.

## Requirements
- R1. Staff can receive mail for `hallandhost.co.uk` on a self-hosted Stalwart server with SMTP/25, submission 587/465, IMAPS 993, and JMAP over HTTPS.
- R2. Staff can use Bulwark webmail at `webmail.hallandhost.co.uk` and Stalwart over HTTPS at `mail.hallandhost.co.uk`, with TLS from Caddy.
- R3. Admin surfaces are restricted by IP allow-list and/or Caddy basic auth.
- R4. Shared mailboxes exist as code: enquiries, bookings, support, accounts, hello, postmaster, abuse, dmarc, privacy.
- R5. Human outbound mail from Stalwart relays through `smtp-relay.brevo.com:587`.
- R6. Transactional mail uses `em.hallandhost.co.uk` with its own SPF/DKIM/DMARC. Marketing uses `news.hallandhost.co.uk` with its own SPF/DKIM/DMARC. Marketing is never sent from the apex.
- R7. DNS as code covers MX, SPF, DKIM (Stalwart + Brevo), DMARC (`p=none`, `rua=mailto:dmarc@…`), MTA-STS, TLS-RPT, autoconfig/autodiscover, and a PTR checklist.
- R8. Host firewall and documented OVH network firewall allow only 22 (restricted CIDRs), 25, 80, 443, 465, 587, 993.
- R9. Compose sets memory limits for a 4 GB VPS; bootstrap adds 2 GiB swap; docs describe moving to VPS-2.
- R10. Restic encrypts backups to R2 (primary) and B2 (secondary). Hourly mail data, nightly config, prune, weekly `restic check`, restore script, and a restore-drill runbook.
- R11. A consistent Stalwart snapshot is taken (brief pause, or a vendor-supported export once verified). DKIM keys, Compose/Caddy config, and Terraform state are in the recovery set.
- R12. Secrets never enter Git. Examples and password-manager notes only. Terraform state is remote or encrypted.
- R13. Modules take `domain`, mailbox list, and sender subdomains so a later client stack can reuse them.
- R14. CI validates format, Terraform, tflint, and secret scanning. CI never applies.
- R15. ONLYOFFICE Cloud is documented as external and must not send as the apex identity.
- R16. Unknown provider resource names and product options are marked TODO, not guessed.

## Design
- Terraform: `terraform/modules/{vps,dns,stalwart}`, `terraform/envs/prod`, R2 backend placeholders.
- Runtime: `compose/docker-compose.yml`, `compose/Caddyfile`, `compose/.env.example`.
- DNS operator view: `dns/`. Live records: `terraform/modules/dns`.
- Mailboxes: `mail-config/mailboxes.yaml` plus prod module inputs.
- Backups: `backup/` scripts and systemd timers.
- Host prep: `scripts/bootstrap.sh`, `check-dns.sh`, `check-ports.sh`, `blocklist-check.md`.
- Operations: `docs/ARCHITECTURE.md`, `RUNBOOK.md`, `GO-LIVE-CHECKLIST.md`, `DELIVERABILITY.md`, `COMPLIANCE.md`, `ONLYOFFICE.md`.

## How each constraint in the intent is met
| Constraint | Met by |
| :---- | :---- |
| UK GDPR and PECR | R6, R15, `docs/COMPLIANCE.md` |
| Placeholders only | R12, R16, `*.example` files |
| No agent/CI apply | R14, `AGENTS.md`, validate workflow |
| 4 GB RAM | R9, Compose limits, swap, VPS-2 notes |
| Firewall allow-list | R8, `scripts/bootstrap.sh`, architecture doc |
| DMARC `p=none` + rua | R7 |
| Unverified options stay TODO | R16 |

## Open questions from the intent
- OVH port 25: carried forward as concern 1.
- Blocklists: carried forward as concern 1.
- Stalwart tag and config keys: carried forward as concern 2.
- Bulwark image and OAuth: carried forward as concern 3.
- Named product owner: carried forward as concern 4.

## Areas of concern
1. Go-live is blocked until OVH confirms inbound and outbound TCP/25 and the IPv4 is checked against Spamhaus and peers. Owner: platform.
2. `flungo/stalwart` resource names, Stalwart health URL, volume path, admin path, relay keys, and snapshot/export method are unverified. Apply must wait. Owner: platform.
3. Bulwark image name, listen port, and OAuth/OIDC against Stalwart are unverified. Owner: platform.
4. Gate decisions need a named product owner and policy owners (security, compliance). Owner: product.
5. Terraform DNS records that still contain `REPLACE_WITH_` must not be applied. Owner: platform.
6. VPS create-via-API may be unavailable; the VPS module currently reads an existing service. Owner: platform.
7. Counsel should review `docs/COMPLIANCE.md` before production mail holds customer data. Owner: compliance.
