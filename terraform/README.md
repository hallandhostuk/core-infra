# Terraform

Remote state is **required**. Do not keep production state on a laptop.

## Backend

`envs/prod/backend.tf` is written for an S3-compatible bucket (Cloudflare R2 is the intended store). Encryption and access keys come from the environment, not Git.

Suggested bootstrap (human, once):

1. Create a dedicated R2 bucket for Terraform state (separate from mail backups).
2. Create an API token scoped to that bucket only.
3. Export `AWS_ACCESS_KEY_ID`, `AWS_SECRET_ACCESS_KEY`, and the R2 endpoint.
4. `cd terraform/envs/prod && terraform init`

If R2 backend init is not ready on day one, use Terraform Cloud or encrypt a local state file with a password-manager-held key and **do not** commit it. Local unencrypted state is not acceptable for production.

## Providers

- `ovh/ovh` — DNS zone records, reverse DNS where the API supports it, VPS data.
- `flungo/stalwart` — domains, accounts, aliases, lists. **TODO:** confirm resource names in the current provider docs before apply.

OVH application key, secret, and consumer key: set `OVH_APPLICATION_KEY`, `OVH_APPLICATION_SECRET`, `OVH_CONSUMER_KEY`. Do not put them in tfvars in Git.

## Apply policy

CI runs `fmt`, `init -backend=false`, `validate`, and `tflint` only. Apply is manual.
