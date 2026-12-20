variable "client_id" {
  type    = string
  default = "hallandhost"
}

variable "domain" {
  type    = string
  default = "hallandhost.co.uk"
}

variable "ovh_zone" {
  type    = string
  default = "hallandhost.co.uk"
}

variable "transactional_subdomain" {
  type    = string
  default = "em"
}

variable "marketing_subdomain" {
  type    = string
  default = "news"
}

variable "mail_hostname" {
  type    = string
  default = "mail.hallandhost.co.uk"
}

variable "webmail_hostname" {
  type    = string
  default = "webmail.hallandhost.co.uk"
}

variable "admin_hostname" {
  type    = string
  default = "admin.hallandhost.co.uk"
}

variable "dmarc_rua" {
  type    = string
  default = "mailto:dmarc@hallandhost.co.uk"
}

variable "vps_service_name" {
  type = string
}

variable "ipv4" {
  type = string
}

variable "admin_ssh_cidrs" {
  type = list(string)
}

variable "stalwart_endpoint" {
  type = string
}

variable "stalwart_username" {
  type = string
}

variable "stalwart_password" {
  type      = string
  sensitive = true
  default   = null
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

variable "brevo_spf_include" {
  type    = string
  default = "include:spf.brevo.com"
}

variable "stalwart_dkim_selector" {
  type    = string
  default = "mail"
}

variable "stalwart_dkim_txt" {
  type = string
}

variable "mta_sts_id" {
  type    = string
  default = "20261220"
}
