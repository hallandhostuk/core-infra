# Stalwart runtime notes

Configuration lives in the `stalwart_data` volume after first boot (`/opt/stalwart` in the official image — **TODO: confirm mount path** for the tag you pin).

## Outbound relay (human mail)

Human mail from `@hallandhost.co.uk` is submitted to Stalwart (587/465), then relayed to:

- host: `smtp-relay.brevo.com`
- port: `587`
- auth: Brevo SMTP login + key from the password manager

**TODO:** set the relay in the current Stalwart admin UI or config schema. Do not guess the JSON/TOML key names.

## Sending identities

| Stream | Domain | Path |
|--------|--------|------|
| Staff / shared mailboxes | `hallandhost.co.uk` | Stalwart → Brevo relay |
| Transactional (apps) | `em.hallandhost.co.uk` | Brevo API/SMTP directly |
| Marketing | `news.hallandhost.co.uk` | Brevo campaigns only |

## Memory (4 GB VPS)

Keep the Compose `mem_limit` at 1536 MiB until you measure. Enable 2 GiB swap (`scripts/bootstrap.sh`). If the working set grows (large IMAP caches, many concurrent sessions), upgrade to **VPS-2** rather than disabling limits.

## DKIM

Generate separate DKIM keys per domain you sign on Stalwart. Publish **public** TXT via Terraform. Private keys stay on the volume and in restic backups only.
