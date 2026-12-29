# AGENTS.md — hallandhost-mail-infra

Live mail for `hallandhost.com` is in the `hallandhost-mail` repository. The Terraform and restic files in this repository are the earlier design. Do not apply them, and do not change DNS, unless a human asks in that session.

This repository follows the **AI-native SDLC playbook**. Agents produce artifacts. Humans own the gates.

## Loop

```
idea / ticket / incident
  → intent.md     [gate: product owner]
  → spec.md       [gate: product owner + policy owners]
  → plan.md       [gate: engineer / tech lead]
  → diff + proof  [CI validate; no terraform apply]
  → review        [REVIEW.md]
  → incident      → new intent.md
```

No accepted `spec.md` → no implementation. No accepted `plan.md` → no code or infra change.

## Homes

| Artifact | Path |
|----------|------|
| Intent home | `intent/<yyyy-mm-dd>-<slug>/intent.md` |
| Spec (committed beside intent) | `intent/<yyyy-mm-dd>-<slug>/spec.md` |
| Plan | `intent/<yyyy-mm-dd>-<slug>/plan.md` |
| Templates | `intent/templates/` |
| Playbook | `docs/SDLC.md` |
| Review policy | `REVIEW.md` |
| Agent context | `CLAUDE.md` and this file |

Source of truth for requirements is the committed `intent.md` + `spec.md` pair in this repo.

## Hard rules

1. Secrets never enter Git. Use `.env.example`, `*.tfvars.example`, and the password manager.
2. Do not run `terraform apply`, `terraform destroy`, or change production DNS/MX unless a human explicitly asks in that session.
3. Do not invent credentials, DKIM values, provider resource names, or Stalwart config keys. Mark unknowns `TODO: verify against current docs`.
4. Do not send marketing from `hallandhost.co.uk`. Transactional is `em.`; marketing is `news.`.
5. Mail agents (when built) are draft-only. Humans send.
6. If the same mistake happens twice, update `CLAUDE.md`.

## Skills

- `.cursor/skills/ai-native-sdlc/` — write and gate artifacts
- `.cursor/skills/secrets-hygiene/` — secrets and state
- `.cursor/skills/mail-infra-safety/` — mail, DNS, backups, PECR split
- `.cursor/skills/uk-compliance/` — UK GDPR / PECR constraints on specs

Claude Code also loads the same skills from `.claude/skills/`.

## Commands

- Validate (CI): `terraform fmt -check -recursive`, `terraform init -backend=false`, `terraform validate`, `tflint`
- Compose syntax: `docker compose -f compose/docker-compose.yml --env-file compose/.env.example config`
- Never treat a green validate as permission to apply.
