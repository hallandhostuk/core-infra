# DNS

Live records are applied by Terraform: `terraform/modules/dns`.

This folder is the operator view: expected records, PTR checklist, and a **review copy** of the same record intent.

## Hostnames

| Name | Role |
|------|------|
| `hallandhost.co.uk` | MX, SPF, DMARC |
| `mail.hallandhost.co.uk` | Stalwart SMTP/IMAP/JMAP (A → VPS IPv4) |
| `webmail.hallandhost.co.uk` | Bulwark |
| `admin.hallandhost.co.uk` | Optional; Caddy IP/auth restricted |
| `mta-sts.hallandhost.co.uk` | MTA-STS policy HTTPS |
| `em.hallandhost.co.uk` | Transactional (Brevo) — **not** the apex |
| `news.hallandhost.co.uk` | Marketing (Brevo) — **not** the apex |

## Policy

- Apex mail is human company mail (Stalwart). Outbound human mail **relays via Brevo**.
- Application/transactional mail uses `em.hallandhost.co.uk` only.
- Marketing uses `news.hallandhost.co.uk` only. **Never send campaigns from the apex domain.**
- DMARC starts at `p=none` with `rua=mailto:dmarc@hallandhost.co.uk`.
- DKIM selectors and TXT values come from Stalwart (after key generation) and from the Brevo console. Placeholders stay in tfvars until those values exist.

## PTR / rDNS

See [PTR-CHECKLIST.md](./PTR-CHECKLIST.md). Forward (`mail.hallandhost.co.uk` → IPv4) and reverse (IPv4 → `mail.hallandhost.co.uk`) must match before go-live.

## Files

- `records.tf.example` — human-readable Terraform intent (the applied module is `terraform/modules/dns`).
- `PTR-CHECKLIST.md` — reverse DNS and port-25 notes.
