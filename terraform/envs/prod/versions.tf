terraform {
  required_version = ">= 1.6.0"

  required_providers {
    ovh = {
      source  = "ovh/ovh"
      version = ">= 0.51.0"
    }
    stalwart = {
      source  = "flungo/stalwart"
      version = ">= 0.1.0"
    }
  }
}
