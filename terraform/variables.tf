# Shared variable declarations for reuse. The prod environment re-exports these
# via terraform/envs/prod so a second client stack can copy envs/prod.

variable "client_id" {
  description = "Short slug for this tenant (used in tags, backup prefixes, resource names)."
  type        = string
  default     = "hallandhost"
}

variable "domain" {
  description = "Primary mail domain."
  type        = string
  default     = "hallandhost.co.uk"
}

variable "transactional_subdomain" {
  description = "Transactional sending subdomain label (full name: em.example.com)."
  type        = string
  default     = "em"
}

variable "marketing_subdomain" {
  description = "Marketing sending subdomain label (full name: news.example.com)."
  type        = string
  default     = "news"
}

variable "mail_hostname" {
  description = "Public hostname for SMTP/IMAP/JMAP (A record target)."
  type        = string
  default     = "mail.hallandhost.co.uk"
}

variable "webmail_hostname" {
  description = "Public hostname for Bulwark webmail."
  type        = string
  default     = "webmail.hallandhost.co.uk"
}

variable "admin_hostname" {
  description = "Optional dedicated admin hostname. Empty string disables the extra vhost."
  type        = string
  default     = "admin.hallandhost.co.uk"
}

variable "dmarc_rua" {
  description = "DMARC aggregate report mailbox."
  type        = string
  default     = "mailto:dmarc@hallandhost.co.uk"
}

variable "vps_service_name" {
  description = "OVH VPS service name (from the OVH control panel). VPS is typically ordered in the panel, then imported."
  type        = string
  default     = "REPLACE_WITH_OVH_VPS_SERVICE_NAME"
}

variable "ipv4" {
  description = "Static IPv4 of the VPS. Fill after the instance exists."
  type        = string
  default     = "REPLACE_WITH_STATIC_IPV4"
}

variable "admin_ssh_cidrs" {
  description = "CIDRs allowed to SSH (port 22). Keep this tight."
  type        = list(string)
  default     = ["REPLACE_WITH_OFFICE_OR_VPN_CIDR"]
}
