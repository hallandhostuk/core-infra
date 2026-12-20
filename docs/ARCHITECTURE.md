# Architecture

## Diagram

```mermaid
flowchart TB
  subgraph internet [Internet]
    Clients[Staff mail clients]
    Browsers[Browsers]
    OtherMX[Other mail servers]
    Brevo[Brevo SMTP and API]
  end

  subgraph ovh [OVHcloud VPS-1 Ubuntu LTS]
    UFW[UFW plus OVH network firewall]
    Caddy[Caddy TLS]
    Stalwart[Stalwart Mail]
    Bulwark[Bulwark webmail]
    Restic[Restic timers]
  end

  subgraph dns [OVH DNS hallandhost.co.uk]
    MX[MX mail.hallandhost.co.uk]
    Auth[SPF DKIM DMARC MTA-STS TLS-RPT]
  end

  subgraph backups [Encrypted backups]
    R2[Cloudflare R2 primary]
    B2[Backblaze B2 secondary]
  end

  OtherMX -->|TCP 25| UFW
  Clients -->|587 465 993| UFW
  Browsers -->|443| UFW
  UFW --> Caddy
  UFW --> Stalwart
  Caddy --> Stalwart
  Caddy --> Bulwark
  Bulwark -->|JMAP HTTPS| Stalwart
  Stalwart -->|relay 587| Brevo
  Brevo -->|em and news subdomains| OtherMX
  Stalwart --> Restic
  Restic --> R2
  Restic --> B2
  MX --> Stalwart
```

## Roles

| Component | Role |
|-----------|------|
| Stalwart | Inbound MX, submission, IMAP, JMAP, CalDAV/CardDAV, admin, DKIM signing for apex |
| Caddy | Automatic TLS for `mail.`, `webmail.`, `admin.`, `mta-sts.` |
| Bulwark | Browser JMAP client |
| Brevo | Relay for human outbound; sole sender for `em.` and `news.` |
| Restic | Hourly mail, nightly config, weekly check |
| Terraform | DNS, VPS inventory, Stalwart accounts when provider is verified |

## Ports (host firewall)

Allow only:

| Port | Purpose | Source |
|------|---------|--------|
| 22 | SSH | `admin_ssh_cidrs` only |
| 25 | SMTP inbound | any (MX) |
| 80 | ACME / redirect | any |
| 443 | HTTPS | any |
| 465 | Submissions | any (auth required) |
| 587 | Submission | any (auth required) |
| 993 | IMAPS | any (auth required) |

UFW is applied by `scripts/bootstrap.sh`. Mirror the same policy on the **OVH network firewall / Edge Network Firewall** so a host misconfig cannot expose extra ports. **TODO:** confirm the current OVH product name and Terraform resource for VPS firewall rules.

Do not publish Stalwart `8080` on the public interface. Caddy is the only HTTPS entry.

## Memory (4 GB)

See `compose/docker-compose.yml` comments. Swap is 2 GiB. Upgrade path: OVH **VPS-2** (more RAM/CPU) using the same Compose file and a restic restore; do not run this stack without limits on 4 GB.

## Outbound split

- Human `@hallandhost.co.uk` → Stalwart → `smtp-relay.brevo.com:587`
- Apps → Brevo → `em.hallandhost.co.uk`
- Campaigns → Brevo → `news.hallandhost.co.uk`

Marketing must never use the apex domain as the From: address.
