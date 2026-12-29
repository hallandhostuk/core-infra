# Runbook

The live mail server is restored with the `hallandhost-mail` repository. See `docs/BACKUP_RESTORE.md` there.

The steps that used to be on this page described the earlier OVH and restic design. Do not use those steps on the live Bluehost server.

A restore needs:

- the vault password, kept somewhere other than the server
- a backup in the R2 backup bucket
- the old server switched off, if a new server is taking over

Never run two servers against the same live mail bucket.
