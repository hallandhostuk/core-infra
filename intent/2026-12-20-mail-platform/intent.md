# Intent: company mail platform
Author: Hall and Host platform (from the 2026-12-20 infrastructure brief). Status: accepted.
Date: 2026-12-20

## Problem
Hall and Host runs 80+ Google Workspace / Microsoft 365 seats mainly for company email. That is costly and ties identity, mail, and marketing to a suite the business wants to leave. There is no version-controlled mail platform, no documented DNS authentication, and no tested restore path.

## Proposed outcome
Staff send and receive `@hallandhost.co.uk` mail on a self-hosted stack the company operates. Shared mailboxes exist for the public roles. Marketing and transactional mail leave on separate subdomains. Backups can rebuild the service on a new VPS. Secrets stay out of Git.

## Affected users and systems
- Hall and Host staff and shared mailboxes
- Customers and suppliers who email the company
- OVHcloud VPS and DNS
- Stalwart, Bulwark, Caddy
- Brevo (relay, `em.`, `news.`)
- Cloudflare R2 and Backblaze B2
- ONLYOFFICE Cloud (external; must not send as the apex)

## Constraints
- UK GDPR and PECR
- Placeholders only; no invented credentials
- No `terraform apply` from an agent or from CI
- 4 GB RAM VPS; swap; documented path to VPS-2
- Firewall: 22 restricted, 25, 80, 443, 465/587, 993
- DMARC starts at `p=none` with `rua=dmarc@`
- Unverified provider options stay TODO

## Open questions
- Is OVH outbound TCP/25 open on the ordered VPS?
- Is the static IPv4 clean on major blocklists?
- Which Stalwart image tag and config keys are current?
- What is the official Bulwark image and OAuth setup?
- Who is the named product owner for gate decisions?
