locals {
  transactional_fqdn = "${var.transactional_subdomain}.${var.domain}"
  marketing_fqdn     = "${var.marketing_subdomain}.${var.domain}"

  shared_mailboxes = [
    { local_part = "enquiries", display = "Enquiries", description = "General event enquiries" },
    { local_part = "bookings", display = "Bookings", description = "Bookings and scheduling" },
    { local_part = "support", display = "Support", description = "Customer support" },
    { local_part = "accounts", display = "Accounts", description = "Invoices and finance" },
    { local_part = "hello", display = "Hello", description = "Public hello address" },
    { local_part = "postmaster", display = "Postmaster", description = "RFC 5321 postmaster" },
    { local_part = "abuse", display = "Abuse", description = "RFC 2142 abuse" },
    { local_part = "dmarc", display = "DMARC", description = "DMARC aggregate reports" },
    { local_part = "privacy", display = "Privacy", description = "UK GDPR / privacy requests" },
  ]
}

module "vps" {
  source           = "../../modules/vps"
  client_id        = var.client_id
  vps_service_name = var.vps_service_name
  ipv4             = var.ipv4
}

module "dns" {
  source = "../../modules/dns"

  zone                  = var.ovh_zone
  domain                = var.domain
  ipv4                  = var.ipv4
  mail_hostname         = var.mail_hostname
  webmail_hostname      = var.webmail_hostname
  admin_hostname        = var.admin_hostname
  transactional_fqdn    = local.transactional_fqdn
  marketing_fqdn        = local.marketing_fqdn
  dmarc_rua             = var.dmarc_rua
  brevo_spf_include     = var.brevo_spf_include
  stalwart_dkim_selector = var.stalwart_dkim_selector
  stalwart_dkim_txt     = var.stalwart_dkim_txt
  brevo_em_dkim_host    = var.brevo_em_dkim_host
  brevo_em_dkim_value   = var.brevo_em_dkim_value
  brevo_news_dkim_host  = var.brevo_news_dkim_host
  brevo_news_dkim_value = var.brevo_news_dkim_value
  mta_sts_id            = var.mta_sts_id
}

module "stalwart" {
  source             = "../../modules/stalwart"
  domain             = var.domain
  transactional_fqdn = local.transactional_fqdn
  marketing_fqdn     = local.marketing_fqdn
  mailboxes          = local.shared_mailboxes
  # Role addresses are real mailboxes (see mail-config/mailboxes.yaml), not aliases.
  # Add staff-facing aliases here later, e.g. info@ -> enquiries@.
  aliases = []
  lists = []
}
