# Runbook — rebuild on a new VPS from R2

Use this when the VPS is lost, disk-corrupt, or you are moving to VPS-2.

## You need

- Password manager: restic password, R2 keys, B2 keys, compose `.env`, Stalwart admin
- Latest successful restic snapshot ID on R2 (B2 if R2 is down)
- OVH access to allocate a new VPS, static IPv4, and PTR
- SSH key that will be allowed on port 22

## Steps

1. **Order a new OVH VPS** (VPS-1 or VPS-2). Install Ubuntu LTS. Note the new IPv4.
2. **Restrict SSH** in OVH and run `scripts/bootstrap.sh` with `ADMIN_SSH_CIDR`.
3. Install this repository to `/opt/hallandhost-mail`.
4. Restore secrets onto the host:
   - `/etc/hallandhost-mail/restic.password`
   - `/etc/hallandhost-mail/backup.env`
   - `compose/.env`
5. `restic snapshots` against R2. Pick the latest `nightly` or `hourly` snapshot that `restic check` considers healthy.
6. Stop nothing on the old host if it is already gone. On the new host, `docker compose` volumes must be empty.
7. `RESTORE_ROOT=/var/tmp/hallandhost-restore ./backup/restore.sh r2 <snapshot>`
8. Recreate the Docker volume and copy restored Stalwart data into the volume mount path (**TODO:** confirm volume name after first compose project start).
9. Restore Caddyfile and compose files if they differ from Git; prefer Git for code, snapshot for mail data and DKIM keys.
10. `docker compose --env-file .env up -d` in `compose/`.
11. Confirm healthchecks, then IMAP login to a test mailbox.
12. **DNS cutover:** point `mail.`, `webmail.`, `admin.`, `mta-sts.` A records to the **new** IPv4. Update PTR to `mail.hallandhost.co.uk`. MX stays `mail.hallandhost.co.uk` (hostname unchanged).
13. Lower TTL the day before a planned move. After cutover, watch inbound queues and DMARC.
14. Re-enable restic timers (`backup/install-systemd.sh`). Run `restic-backup-nightly.sh` once.
15. Update `terraform.tfvars` `ipv4` and apply DNS module when ready.

## If R2 is unavailable

Repeat restore from B2 (`./backup/restore.sh b2 latest`).

## What this runbook does not do

- It does not recreate Brevo domain authentication (that lives at Brevo + DNS).
- It does not invent new DKIM keys unless the snapshot lacks them; if you must rotate, publish new TXT and keep old selectors until mail in flight is done.
