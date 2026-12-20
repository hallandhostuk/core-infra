---
name: ai-native-sdlc
description: Follow the AI-native SDLC loop in this repo. Use when starting work, writing intent.md, spec.md, or plan.md, reviewing a change, or when asked to implement mail-infra features.
---

# AI-native SDLC

Read `docs/SDLC.md` and `AGENTS.md` first.

## When asked to build or change something

1. Find or create `intent/<yyyy-mm-dd>-<slug>/intent.md` from `intent/templates/intent.md`.
2. Stop if intent status is not `accepted`, unless the user is only drafting intent.
3. Write or update `spec.md` from the accepted intent. Number requirements. Flag concerns with owners.
4. Stop if spec status is not `accepted`, unless the user is only reviewing the spec.
5. Write `plan.md` naming files, order, risks, and proof.
6. Stop if plan status is not `accepted`, unless the user explicitly authorises implementation in this session.
7. Implement only what the plan names. Update `plan.md` if the work diverges.
8. Run the proof commands in `CLAUDE.md`. Do not `terraform apply`.

## Spec quality bar

- Requirements are numbered `R1…` and testable.
- Design names real paths in this repo.
- Every intent constraint maps to a requirement or a flagged concern.
- Open questions are answered or carried forward.
- Concerns name an owner (security, compliance, platform, product).

## Do not

- Skip artifacts because the change “is small”. A one-line DNS fix still needs a short intent/spec/plan, or an explicit human waiver in the session.
- Approve your own gate. Status `accepted` is a human decision.
