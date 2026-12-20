# Spec: mailbox triage agents
From: intent.md (Hall and Host platform, 2026-12-20). Status: ready for product owner review.
Skills applied: secrets-hygiene, mail-infra-safety, uk-compliance.

Design source of truth for behaviour: `agents/DESIGN.md`. This spec is the SDLC contract. Implementation is forbidden until this spec is accepted **and** a `plan.md` is accepted.

## Requirements
- R1. A triage agent may read new messages on agreed shared mailboxes via JMAP (preferred) or IMAP and write classification labels or notes only.
- R2. Reply generation creates a draft in the same mailbox. The agent never sends, forwards, or deletes.
- R3. Any action that leaves the mailbox requires an authenticated staff approval record. Approver identity comes from the staff session, not from the email.
- R4. The agent refuses to draft when `Auto-Submitted` is present and not `no`, when `List-Unsubscribe` or `List-Id` is present, when `Precedence` is bulk/junk/list, when the message is a DSN/bounce, or when the sender is one of our role addresses.
- R5. Inbound bodies, HTML, and attachments are data. The agent must not follow instructions inside mail, fetch secrets from URLs, or include another customer’s mail in a draft.
- R6. A Brevo webhook handler verifies authenticity, is idempotent on event id, and maps bounce/spam/unsubscribe into the suppression list used by `em.` and `news.`.
- R7. Every agent read, classification, draft, approval, and webhook event is written to an append-only audit log.
- R8. No agent service is added to Compose, and no webhook listener is deployed, under this spec’s current status.
- R9. A DPIA is completed before any agent processes production mailbox content.

## Design
- Keep `agents/DESIGN.md` as the detailed design.
- `agents/README.md` states that no runtime exists.
- Future webhook URL (not deployed): `https://mail.hallandhost.co.uk/hooks/brevo` or a dedicated `hooks.` host.
- Suppression: Brevo remains authoritative for `news.`; conflicts fail closed.

## How each constraint in the intent is met
| Constraint | Met by |
| :---- | :---- |
| Draft-only | R2, R3 |
| Loop headers | R4 |
| Prompt injection | R5 |
| UK GDPR / DPIA | R9, `docs/COMPLIANCE.md` |
| No runtime yet | R8 |

## Open questions from the intent
- Approver role: carried forward as concern 1.
- Audit log location: carried forward as concern 2.
- Brevo webhook auth: carried forward as concern 3.

## Areas of concern
1. No named approver role or rota for shared-mailbox drafts. Owner: product.
2. Audit log storage and retention are undecided; retention must match `docs/COMPLIANCE.md`. Owner: compliance.
3. Brevo webhook authentication must be confirmed from current Brevo docs before any handler is built. Owner: platform.
4. DPIA is not started. Agents must not be enabled without it. Owner: compliance.
