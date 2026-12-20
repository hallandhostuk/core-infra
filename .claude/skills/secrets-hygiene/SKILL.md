---
name: secrets-hygiene
description: Keep secrets out of Git and logs. Use when editing env files, Terraform, backup config, Compose, docs, or when a change might touch credentials, DKIM, or state.
---

# Secrets hygiene

- Commit only `*.example` files for secrets.
- Never write real API keys, SMTP passwords, restic passwords, or DKIM private keys.
- Terraform state is remote (R2) or encrypted. Do not commit `*.tfstate` or `*.tfvars`.
- If a secret appears in a diff, stop and remove it. Do not “placeholder it later”.
- Docs may name secret *items* in the password manager, never values.
