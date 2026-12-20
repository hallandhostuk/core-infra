# Plan: company mail platform (from intent.md 2026-12-20)
Status: scaffold implemented; production apply not authorised.

The 2026-12-20 session scaffolded the repository before this playbook was installed. This plan records that work and the remaining proof. It does not authorise `terraform apply` or MX cutover.

## Files that change
Already present: `terraform/`, `compose/`, `dns/`, `backup/`, `mail-config/`, `scripts/`, `docs/`, `.github/workflows/validate.yml`, `.pre-commit-config.yaml`, `.gitignore`.

Playbook install (this change): `AGENTS.md`, `CLAUDE.md`, `REVIEW.md`, `docs/SDLC.md`, `intent/`, `.cursor/skills/`, `.cursor/rules/`.

## Order of work
1. Keep the scaffold; do not invent provider fields to make validate “look finished”.
2. Product owner reviews `spec.md` and names concern owners.
3. Platform verifies OVH port 25, blocklists, Stalwart/Bulwark docs, and fills real (non-Git) values.
4. Human-only: state backend, `terraform plan`, then apply DNS after DKIM values exist.
5. Human-only: bootstrap VPS, Compose up, backup timers, restore drill, then MX cutover per `docs/GO-LIVE-CHECKLIST.md`.

## Risks
- Applying TODO resource names will fail or misconfigure mail.
- Cutting MX before PTR, port 25, and relay tests will lose inbound mail.
- A 4 GB host without swap will OOM under Stalwart + Bulwark + restic.

## Proof
- `terraform fmt -check -recursive` from `terraform/`
- `terraform init -backend=false && terraform validate` in `terraform/envs/prod` (needs network for providers; human workstation, not this playbook install)
- `docker compose -f compose/docker-compose.yml --env-file compose/.env.example config`
- After a real host exists: `scripts/check-dns.sh`, `scripts/check-ports.sh`, `backup/restore-test.sh`

Healthy CI: validate job green, no apply step executed.
