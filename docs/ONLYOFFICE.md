# ONLYOFFICE Cloud (external)

ONLYOFFICE is **not** deployed on the mail VPS.

- Staff use ONLYOFFICE Cloud for collaborative documents.
- If ONLYOFFICE sends notification email, configure it to use Brevo on `em.hallandhost.co.uk`, not the Stalwart MX identity.
- Documents stored in ONLYOFFICE are outside restic mail backups. Confirm ONLYOFFICE retention and DPA separately (`COMPLIANCE.md`).
- Do not open the mail VPS firewall for ONLYOFFICE-specific ports.
