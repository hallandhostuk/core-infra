# Compliance (UK)

This is an operational control document, not legal advice. Have counsel review before go-live.

## UK GDPR

Hall and Host is the **controller** for customer and staff personal data in mailboxes (names, emails, event details, invoices).

Processors / sub-processors (typical):

| Party | Role | Data |
|-------|------|------|
| OVHcloud | VPS + DNS hosting | Mailbox store, logs, IPs |
| Brevo | SMTP relay, transactional, marketing | Envelope, content in transit/storage per Brevo DPA |
| Cloudflare | R2 backups | Encrypted restic blobs |
| Backblaze | B2 backups | Encrypted restic blobs |
| ONLYOFFICE Cloud | Document editing (external) | Documents staff open there |

Execute or accept each vendor **DPA**. Record subprocessors in the company privacy notice.

Lawful bases: contract (bookings), legitimate interests (B2B enquiries, security logs), consent where PECR requires it for marketing.

Data-subject requests: `privacy@hallandhost.co.uk`. Export or erase mailbox content per the retention schedule. Backups expire on the restic retention cycle; document that residual copies age out.

## PECR

- Marketing email to individuals requires consent or the soft opt-in rules where they apply.
- Every marketing message from `news.hallandhost.co.uk` must include identity, a working unsubscribe, and honour opt-out promptly.
- Do not send marketing from `@hallandhost.co.uk` or from transactional `em.` streams.
- Cookies on Bulwark: review whether a banner is required for non-essential cookies.

## Retention (starting policy — confirm with the business)

| Data | Retention |
|------|-----------|
| Staff / shared mailbox content | Duration of employment or business need; then archive or delete |
| DMARC / TLS-RPT reports | 12 months |
| Server auth logs | 90 days |
| Restic hourly | 48 hours + 14 daily |
| Restic weekly/monthly | 8 weeks / 12 months |
| Brevo campaign logs | Per Brevo + marketing need |

## Security measures

- TLS for client access and HTTPS
- Encrypted backups; restic password offline
- Least-privilege admin; SSH CIDR restrict
- No secrets in Git
- Access reviews for shared mailboxes quarterly

## International transfers

If a sub-processor stores data outside the UK, record the transfer mechanism (adequacy, IDTA, or UK Addendum) in the vendor register.

## Agents (future)

The design in `agents/DESIGN.md` processes mailbox content. Complete a DPIA before enabling any agent.
