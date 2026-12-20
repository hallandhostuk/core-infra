# Architecture

Hall and Host mail on one OVH VPS: Stalwart stores and routes company mail, Caddy terminates HTTPS, Bulwark is the browser client, Brevo carries relayed human mail plus `em.` and `news.`, restic copies encrypted snapshots to R2 and B2.

## System context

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

## Inbound mail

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

## Staff access

```mermaid
flowchart LR
  Phone[Phone or desktop client]
  Browser[Browser]
  Caddy[Caddy :443]
  SW[Stalwart]
  BW[Bulwark]

  Phone -->|993 IMAPS| SW
  Phone -->|587 or 465 submission| SW
  Browser -->|webmail.hallandhost.co.uk| Caddy
  Browser -->|mail.hallandhost.co.uk JMAP| Caddy
  Caddy --> BW
  Caddy --> SW
  BW -->|JMAP| SW
```

Admin UI is on the Stalwart HTTPS path and is limited by IP allow-list and/or Caddy basic auth. Port 8080 is not published on the host.

## Outbound identities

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

Marketing never uses the apex From address. A complaint spike on `news.` must not burn `hallandhost.co.uk`.

## DNS authentication

```mermaid
flowchart LR
  Apex[hallandhost.co.uk]
  Mail[mail.hallandhost.co.uk]
  Em[em.hallandhost.co.uk]
  News[news.hallandhost.co.uk]

  Apex --> MX[MX to mail]
  Apex --> SPF1[SPF ip4 plus Brevo]
  Apex --> DKIM1[Stalwart DKIM]
  Apex --> DMARC1["DMARC p=none rua=dmarc@"]
  Mail --> PTR[PTR matches A]
  Em --> SPF2[SPF Brevo]
  Em --> DKIM2[Brevo DKIM]
  News --> SPF3[SPF Brevo]
  News --> DKIM3[Brevo DKIM]
```

## Backups and rebuild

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

Hourly mail snapshots, nightly config, weekly `restic check`. Full rebuild: `docs/RUNBOOK.md`.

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

Published docs site: see [GITHUB-PAGES.md](./GITHUB-PAGES.md).
