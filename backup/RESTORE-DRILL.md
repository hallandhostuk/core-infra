# Restore drill runbook

Run at least **quarterly**, and after any backup-script change.

## Preconditions

- Production mail stays up. This drill restores to `/var/tmp/...` only.
- `backup.env` and `restic.password` are available from the password manager.
- You are on the mail VPS or a clean rebuild host with restic installed.

## Steps

1. `sudo ./backup/restic-check.sh` — both R2 and B2 must pass.
2. `sudo ./backup/restore-test.sh` — restores latest R2 snapshot to a temp directory.
3. Confirm the extract contains Stalwart data, Caddyfile, and compose file.
4. Optionally restore the same snapshot from **B2** to a second temp directory and compare file counts.
5. On a **spare** VM (preferred): follow `docs/RUNBOOK.md` far enough to boot Stalwart from the restored volume on a non-production hostname. Do not point production MX at the spare.
6. Record: date, snapshot IDs (R2 and B2), duration, operator, pass/fail, issues.
7. Delete drill directories.

## Fail criteria

- `restic check` errors
- missing Stalwart data or DKIM material
- restore succeeds on R2 but not B2 (secondary is not optional)
- spare boot cannot open a test mailbox

## Full rebuild

See `docs/RUNBOOK.md` (new VPS, restore from R2, DNS cutover).
