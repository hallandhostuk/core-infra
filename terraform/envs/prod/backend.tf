# Remote state on Cloudflare R2 (S3-compatible).
# Fill bucket/endpoint after the state bucket exists. Credentials come from
# AWS_ACCESS_KEY_ID / AWS_SECRET_ACCESS_KEY in the operator environment.
#
# TODO: confirm R2 backend flags for your Terraform version (skip_* options).
# State must be encrypted in transit (HTTPS) and the bucket must not be public.

terraform {
  backend "s3" {
    bucket = "REPLACE_WITH_TF_STATE_BUCKET"
    key    = "hallandhost-mail-infra/prod/terraform.tfstate"
    region = "auto"

    endpoints = {
      s3 = "https://REPLACE_WITH_ACCOUNT_ID.r2.cloudflarestorage.com"
    }

    skip_credentials_validation = true
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
    use_path_style              = true

    # TODO: enable native state encryption or bucket default encryption.
    # encrypt = true
  }
}
