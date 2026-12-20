# Go-live checklist

## Before any production MX change

- [ ] OVH VPS Ubuntu LTS, static IPv4, PTR set (`dns/PTR-CHECKLIST.md`)
- [ ] OVH outbound TCP/25 confirmed working from the VPS
- [ ] IPv4 not on major blocklists (`scripts/blocklist-check.md`)
- [ ] UFW + OVH network firewall match the allow-list
- [ ] SSH limited to admin CIDRs; key-only auth
- [ ] `compose/.env` filled from the password manager; images pinned
- [ ] Stalwart admin secret rotated after first boot
- [ ] TLS certificates issued for mail / webmail / admin / mta-sts
- [ ] Admin UI reachable only from allow-listed IP or basic auth
- [ ] Shared mailboxes created; passwords in the password manager
- [ ] DKIM public keys published; test message passes DKIM
- [ ] SPF includes VPS IPv4 and Brevo; DMARC `p=none` with rua
- [ ] Brevo relay configured on Stalwart; test outbound lands in an external inbox
- [ ] `em.` and `news.` authenticated in Brevo with **separate** DKIM
- [ ] Restic initialised on R2 and B2; hourly/nightly/check timers enabled
- [ ] Restore drill completed once (`backup/RESTORE-DRILL.md`)
- [ ] Terraform state backend initialised (remote/encrypted)

## Mailbox migration

- [ ] Export/import plan from Google Workspace or M365 (IMAP sync or provider tools)
- [ ] Keep old MX at low TTL during overlap if using dual delivery — document the window
- [ ] Staff clients: IMAP `mail.hallandhost.co.uk:993`, submission `587`, or Bulwark
- [ ] Autoconfig/autodiscover checked on one phone and one desktop client

## Cutover

- [ ] Change MX to `10 mail.hallandhost.co.uk.`
- [ ] Send/receive tests: apex, shared mailboxes, `em.` transactional, no marketing from apex
- [ ] Watch logs, fail2ban, disk, RAM for 72 hours

## After

- [ ] Review DMARC rua reports for two weeks
- [ ] Move MTA-STS from `testing` to `enforce` and bump policy id
- [ ] Plan DMARC `p=quarantine` then `p=reject`
