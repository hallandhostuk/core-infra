# PTR / reverse DNS checklist

Complete this **before** sending production mail.

- [ ] OVH VPS has a **static IPv4** (not a recycled address still on blocklists).
- [ ] `A` record: `mail.hallandhost.co.uk` → that IPv4.
- [ ] Reverse DNS (PTR) on the IPv4 → `mail.hallandhost.co.uk.` (trailing dot as required by OVH UI).
- [ ] Forward-confirmed reverse DNS: PTR hostname resolves back to the same IPv4.
- [ ] HELO/EHLO name on Stalwart is `mail.hallandhost.co.uk` (TODO: confirm the current Stalwart setting name).
- [ ] OVH has **not** blocked outbound TCP/25. Open a support ticket if port 25 is filtered. See `docs/DELIVERABILITY.md`.
- [ ] IPv4 is not listed on Spamhaus, Barracuda, SpamCop, or SORBS (`scripts/blocklist-check.md`).
- [ ] If IPv6 is enabled later, add AAAA + IPv6 PTR + SPF `ip6:` in the same change window. This scaffold is IPv4-only.

PTR is set in the OVH panel until the Terraform reverse-DNS resource is verified (`terraform/modules/vps/main.tf`).
