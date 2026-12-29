# Architecture

This is the live Hall & Host mail service, as deployed from the `hallandhost-mail` repository. The Terraform, Compose and restic files in this repository describe an earlier OVH design. They are not what is running.

## Live service

| Item | Value |
|------|-------|
| Server | Bluehost VPS, Rocky Linux 10, `129.121.92.170` |
| Mail domain | `hallandhost.com` |
| Server name | `mail.hallandhost.com` |
| Webmail | `https://webmail.hallandhost.com` |
| DNS | Hostinger |
| Mail software | Stalwart 1.3.2 |
| Webmail software | Bulwark 1.26.2 |
| HTTPS | Caddy 2.11.9 |
| Outgoing mail | Brevo, `smtp-relay.brevo.com` port 587 |
| Message bodies | Cloudflare R2 bucket `hallandhost-mail-blobs` |
| Backups | Cloudflare R2 bucket `hallandhost-mail-backup`, kept 30 days |

`hallandhost.co.uk` is the company website. Mail for that domain is not switched on, and it is not forwarded to `.com`.

## How mail moves

```mermaid
flowchart LR
  Other[Other mail server] -->|port 25| SW[Stalwart]
  Staff[Staff] -->|HTTPS| Caddy[Caddy]
  Caddy --> BW[Bulwark]
  BW -->|JMAP| SW
  Staff -->|IMAP 993 or SMTP 587/465| SW
  SW -->|hallandhost.com| SW
  SW -->|other domains| Brevo[Brevo]
  SW --> Bodies[R2 mail bodies]
  SW --> Backup[R2 backups]
```

- Incoming mail arrives on port 25.
- Mail between `@hallandhost.com` addresses stays on the server.
- Mail to any other domain leaves through Brevo.
- People use webmail, or a mail app with IMAP on port 993 and sending on port 587 or 465.
- POP is not offered.

## Backups

Every night Stalwart saves its database to the backup bucket. A timer then copies new mail bodies and the webmail settings. Deleted mail bodies are kept for a short time so an older backup can still be restored. A restore is done with the playbook in `hallandhost-mail`, not with the restic scripts in this repository.

## Public help site

The `site/` folder is the user help site. Publishing steps are in [GITHUB-PAGES.md](./GITHUB-PAGES.md).
