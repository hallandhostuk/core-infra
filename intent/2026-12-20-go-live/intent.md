# Intent: production mail go-live
Author: Hall and Host platform. Status: draft.
Date: 2026-12-20

## Problem
The mail platform exists as IaC only. Staff still depend on the current suite. Cutting MX without verified port 25, PTR, relay, backups, and a restore drill would drop or leak mail.

## Proposed outcome
Company mail for `hallandhost.co.uk` is served from the new stack, staff can send and receive, backups have passed a drill, and the old MX is retired on a planned window.

## Affected users and systems
Staff, customers, OVH DNS, Stalwart, Brevo, current Google Workspace / M365 tenants.

## Constraints
- Spec `intent/2026-12-20-mail-platform/spec.md` must be accepted first
- Concerns 1–3 and 5–6 on that spec must be closed
- Human executes apply, DNS, and MX
- `docs/GO-LIVE-CHECKLIST.md` is the cutover list

## Open questions
- Migration method from the current suite (IMAP sync vs export)?
- Dual-delivery window length?
- Who is on-call for the first 72 hours?
