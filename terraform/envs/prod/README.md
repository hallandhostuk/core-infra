# Production environment

```bash
cp terraform.tfvars.example terraform.tfvars
# fill placeholders; export secrets in the shell, not in Git

export OVH_APPLICATION_KEY=...
export OVH_APPLICATION_SECRET=...
export OVH_CONSUMER_KEY=...
export TF_VAR_stalwart_password=...

terraform init
terraform plan
# terraform apply   # manual only, after TODOs are verified
```

Remote state: see `backend.tf` and `terraform/README.md`.
