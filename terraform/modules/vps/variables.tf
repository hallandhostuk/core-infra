variable "client_id" {
  type = string
}

variable "vps_service_name" {
  description = "OVH VPS service name from the control panel."
  type        = string
}

variable "ipv4" {
  description = "Expected static IPv4 (checked against the data source when available)."
  type        = string
}

variable "display_name" {
  type    = string
  default = "hallandhost-mail"
}
