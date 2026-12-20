---
name: uk-compliance
description: Apply UK GDPR and PECR constraints when writing specs or changing mail, backups, marketing, or agents. Use for any change that stores or sends personal data.
---

# UK compliance

Read `docs/COMPLIANCE.md`.

- Hall and Host is the controller for mailbox personal data.
- Sub-processors in play: OVH, Brevo, Cloudflare R2, Backblaze B2, ONLYOFFICE Cloud (external).
- Marketing on `news.` needs PECR-compliant consent/soft opt-in and a working unsubscribe.
- `privacy@` is the data-subject request mailbox.
- Future mail agents need a DPIA before processing mailbox content.
- Specs must flag compliance conflicts with a named owner. This skill is not legal advice.
