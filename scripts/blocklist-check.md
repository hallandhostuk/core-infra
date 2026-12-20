# Blocklist check notes

Do this on the **static IPv4** before MX cutover and again 24 hours after the first production sends.

This repository does **not** call blocklist APIs automatically.

## Manual checks (browser)

Look up the VPS IPv4 on:

- Spamhaus (SBL, XBL, PBL, CSS) — https://check.spamhaus.org/
- Barracuda Reputation — https://www.barracudacentral.org/lookups
- SpamCop — https://www.spamcop.net/bl.shtml
- Microsoft SNDS / JMRP (enrol the IP after go-live)
- Google Postmaster Tools (domain, after mail flows)

Also confirm the IP is not a known OVH dynamic/residential range mis-issued as VPS.

## If listed

1. Stop outbound campaigns.
2. Identify the listing cause (compromised mailbox, open relay, recycled IP).
3. Request delisting only after the cause is fixed.
4. Consider a new IPv4 from OVH if the address is burned.

## HELO and PTR

Many lists and receivers score a missing or mismatched PTR as heavily as a listing. Complete `dns/PTR-CHECKLIST.md` first.
