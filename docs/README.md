# hallandhost-mail-infra documentation

| Document | Contents |
|----------|----------|
| [ARCHITECTURE.md](./ARCHITECTURE.md) | Components, ports, mermaid diagram, OVH firewall |
| [RUNBOOK.md](./RUNBOOK.md) | Rebuild on a new VPS from R2 |
| [GO-LIVE-CHECKLIST.md](./GO-LIVE-CHECKLIST.md) | Cutover from Google Workspace / M365 |
| [COMPLIANCE.md](./COMPLIANCE.md) | UK GDPR, PECR, DPA, sub-processors, retention |
| [DELIVERABILITY.md](./DELIVERABILITY.md) | SPF/DKIM/DMARC, Brevo, port 25, reputation |
| [SDLC.md](./SDLC.md) | AI-native SDLC loop, artifact homes, current changes |
| [GITHUB-PAGES.md](./GITHUB-PAGES.md) | Publish the static docs site |

## Password manager

Create items (names only; values never enter Git):

- OVH API application key / secret / consumer key
- OVH VPS root or deploy SSH key
- Stalwart admin user + secret
- Shared mailbox passwords
- Brevo SMTP login + key; Brevo API key
- Cloudflare R2 backup keys; R2 Terraform-state keys
- Backblaze B2 application key
- Restic repository password (long, offline copy)
- Caddy admin basic-auth password
- Bulwark OAuth/OIDC client secret (when configured)

## External systems

- **ONLYOFFICE Cloud** — document editing SaaS. Not hosted on this VPS. If it sends mail, it must use `em.hallandhost.co.uk` via Brevo, not the apex MX.
- **Brevo** — outbound relay + transactional + marketing.
- **OVHcloud** — VPS, DNS, optional network firewall.
- **Cloudflare R2 / Backblaze B2** — restic targets.

## Multi-client reuse

Modules take `domain`, mailbox lists, and sender subdomains as variables. A second client gets a new `terraform/envs/<client>`, new DKIM keys, new Brevo account or sub-account, and a new backup prefix. Never share Hall and Host secrets.
