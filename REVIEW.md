# Review policy

Review the diff against `spec.md`, `plan.md`, and this file. Classify findings as **Important** or **Nit**. Skip style nits that `terraform fmt` already covers.

## Passes

1. **Bugs and logic** — wrong ports, wrong hostnames, backup paths that cannot restore, DNS that cannot authenticate mail.
2. **Security** — secrets in Git, world-open SSH, admin UI without IP/auth, unverified webhook endpoints, restic password in the backup set.
3. **Spec compliance** — every requirement ID in the change’s `spec.md` is addressed or explicitly deferred. Plan files match the diff.
4. **Mail policy** — apex vs `em.` vs `news.` split; DMARC/SPF/DKIM present as placeholders or real values; no marketing from the apex.
5. **Compliance** — UK GDPR / PECR notes still true; subprocessors unchanged or `docs/COMPLIANCE.md` updated.
6. **Operability** — runbook/checklist updated if restore, ports, or go-live steps changed.

## Important

- Secret, credential, or private key in the diff
- `terraform apply` automation
- MX/SPF/DKIM/DMARC regression
- Backup that cannot restore mail data + DKIM
- Spec requirement silently dropped

## Nit

- Wording, comment typos, unused output

## After review

If the same mistake appears twice, add it to `CLAUDE.md` in the same change.
