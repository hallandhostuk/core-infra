terraform {
  required_version = ">= 1.6.0"

  required_providers {
    ovh = {
      source = "ovh/ovh"
      # TODO: pin to the version you validate in CI after `terraform init`.
      version = ">= 0.51.0"
    }
    stalwart = {
      source = "flungo/stalwart"
      # TODO: confirm this is the published registry source and current version.
      version = ">= 0.1.0"
    }
  }
}
