---
name: mail-infra-safety
description: Apply Hall and Host mail, DNS, backup, and sending-identity rules. Use when changing Terraform DNS, Compose, Stalwart, Brevo, Caddy, restic, or go-live docs.
---

# Mail infra safety

- Apex `hallandhost.co.uk` is human/company mail via Stalwart. Outbound human mail relays through Brevo.
- Transactional sending is `em.hallandhost.co.uk` only.
- Marketing sending is `news.hallandhost.co.uk` only. Never campaign from the apex.
- Firewall allow-list: 22 (restricted), 25, 80, 443, 465, 587, 993.
- Admin UI is IP-restricted and/or basic-auth.
- Backups: consistent Stalwart snapshot, DKIM, compose/Caddy, restore drill.
- Do not guess OVH, Stalwart, or Bulwark option names. Leave `TODO: verify against current docs`.
- Do not run `terraform apply` or change live MX unless a human explicitly orders it.
