# Deliverability

## Identities

| From domain | Use | Signer |
|-------------|-----|--------|
| `hallandhost.co.uk` | Human and shared mailboxes | Stalwart DKIM + Brevo relay |
| `em.hallandhost.co.uk` | Transactional | Brevo DKIM |
| `news.hallandhost.co.uk` | Marketing | Brevo DKIM |

Never send campaigns from the apex. A complaint spike on marketing must not burn the company domain.

## DNS authentication

1. SPF apex: `ip4:<vps>` + Brevo include, `-all` after testing.
2. DKIM: Stalwart selector on apex; Brevo selectors on `em.` and `news.`. Values are copied from those systems, never invented.
3. DMARC: start `p=none`, `rua=mailto:dmarc@hallandhost.co.uk`, strict alignment when ready.
4. MTA-STS + TLS-RPT: policy on `mta-sts.hallandhost.co.uk`.
5. PTR matches `mail.hallandhost.co.uk`.

## Brevo

- Human outbound: Stalwart relay `smtp-relay.brevo.com:587`.
- Authenticate `em.` and `news.` in the Brevo console; paste DNS into tfvars.
- Webhooks: bounces, complaints, unsubscribes (see `agents/DESIGN.md` for the future handler). Until the handler exists, process Brevo suppression lists manually and do not mail suppressed addresses.
- Suppression sync: marketing suppressions stay authoritative in Brevo for `news.`.

## OVH port 25

Many clouds filter outbound 25. **Verify on this VPS** (`scripts/check-ports.sh`). If blocked, request SMTP unblocking from OVH before MX cutover. Inbound 25 must also be open for other servers to deliver.

## Warm-up

New IPs have no reputation. For the first weeks:

- Send human mail first, low volume
- No purchased lists
- Watch bounces and spam-folder placement at Gmail, Microsoft, Yahoo

## Monitoring

- DMARC aggregate reports to `dmarc@`
- TLS-RPT to the same mailbox
- Google Postmaster Tools and Microsoft SNDS after volume exists
- Blocklist re-check weekly for the first month
