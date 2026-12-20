# Intent: mailbox triage agents
Author: Hall and Host platform (from the 2026-12-20 brief, agents folder). Status: accepted.
Date: 2026-12-20

## Problem
Shared mailboxes (`enquiries@`, `bookings@`, `support@`) will collect event mail that staff must classify and answer. An unsupervised agent that sends replies would create loops, leak data, or breach PECR. Brevo bounce and unsubscribe events also need a safe handler later.

## Proposed outcome
A written design exists for JMAP/IMAP triage, draft-only replies, human approval, Brevo webhooks, loop prevention, prompt-injection guardrails, and audit logging. No agent runtime ships until a later plan is accepted.

## Affected users and systems
- Staff who own shared mailboxes
- Customers who email those mailboxes
- Stalwart JMAP/IMAP, Bulwark, Brevo webhooks
- Future audit log and suppression store

## Constraints
- Draft-only; a human sends
- Honour `Auto-Submitted`, `List-Unsubscribe`, and related loop headers
- Treat inbound mail as untrusted (prompt injection)
- UK GDPR: mailbox content is personal data; DPIA before processing
- No agent containers in Compose in this change

## Open questions
- Which staff role approves drafts?
- Where does the audit log live (Stalwart, separate store)?
- What is the current Brevo webhook authentication method?
