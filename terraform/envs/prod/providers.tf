provider "ovh" {
  # Reads OVH_ENDPOINT, OVH_APPLICATION_KEY, OVH_APPLICATION_SECRET, OVH_CONSUMER_KEY.
  endpoint = "ovh-eu"
}

provider "stalwart" {
  # TODO: confirm provider configuration block (url vs endpoint, auth scheme).
  # Credentials: prefer STALWART_* environment variables over tfvars.
  url      = var.stalwart_endpoint
  username = var.stalwart_username
  password = var.stalwart_password
}
