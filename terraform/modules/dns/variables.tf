variable "zone" {
  description = "OVH DNS zone (apex domain)."
  type        = string
}

variable "domain" {
  type = string
}

variable "ipv4" {
  type = string
}

variable "mail_hostname" {
  type = string
}

variable "webmail_hostname" {
  type = string
}

variable "admin_hostname" {
  type = string
}

variable "transactional_fqdn" {
  description = "e.g. em.hallandhost.co.uk"
  type        = string
}

variable "marketing_fqdn" {
  description = "e.g. news.hallandhost.co.uk"
  type        = string
}

variable "dmarc_rua" {
  type = string
}

variable "brevo_spf_include" {
  type    = string
  default = "include:spf.brevo.com"
}

variable "stalwart_dkim_selector" {
  type = string
}

variable "stalwart_dkim_txt" {
  type = string
}

variable "brevo_em_dkim_host" {
  type = string
}

variable "brevo_em_dkim_value" {
  type = string
}

variable "brevo_news_dkim_host" {
  type = string
}

variable "brevo_news_dkim_value" {
  type = string
}

variable "mta_sts_id" {
  description = "MTA-STS policy id; bump when the policy file changes."
  type        = string
  default     = "20261220"
}

variable "ttl" {
  type    = number
  default = 3600
}
