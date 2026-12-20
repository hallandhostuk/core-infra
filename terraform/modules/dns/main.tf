# DNS records for company mail.
# TODO: confirm ovh_domain_zone_record argument names (zone, subdomain, fieldtype, target, ttl)
# against current OVH provider docs before apply.
#
# Records that still contain REPLACE_WITH_ must not be applied.

locals {
  # Apex SPF: Stalwart IPv4 + Brevo (relay). Tighten after go-live if Brevo is the only outbound path.
  spf_apex = "v=spf1 ip4:${var.ipv4} ${var.brevo_spf_include} -all"

  # Marketing and transactional must not share the apex identity.
  spf_em   = "v=spf1 ${var.brevo_spf_include} -all"
  spf_news = "v=spf1 ${var.brevo_spf_include} -all"

  mail_sub     = trimsuffix(var.mail_hostname, ".${var.domain}")
  webmail_sub  = trimsuffix(var.webmail_hostname, ".${var.domain}")
  admin_sub    = var.admin_hostname == "" ? "" : trimsuffix(var.admin_hostname, ".${var.domain}")
  em_sub       = trimsuffix(var.transactional_fqdn, ".${var.domain}")
  news_sub     = trimsuffix(var.marketing_fqdn, ".${var.domain}")
}

resource "ovh_domain_zone_record" "a_mail" {
  zone      = var.zone
  subdomain = local.mail_sub
  fieldtype = "A"
  ttl       = var.ttl
  target    = var.ipv4
}

resource "ovh_domain_zone_record" "a_webmail" {
  zone      = var.zone
  subdomain = local.webmail_sub
  fieldtype = "A"
  ttl       = var.ttl
  target    = var.ipv4
}

resource "ovh_domain_zone_record" "a_admin" {
  count     = var.admin_hostname == "" ? 0 : 1
  zone      = var.zone
  subdomain = local.admin_sub
  fieldtype = "A"
  ttl       = var.ttl
  target    = var.ipv4
}

resource "ovh_domain_zone_record" "mx" {
  zone      = var.zone
  subdomain = ""
  fieldtype = "MX"
  ttl       = var.ttl
  target    = "10 ${var.mail_hostname}."
}

resource "ovh_domain_zone_record" "spf_apex" {
  zone      = var.zone
  subdomain = ""
  fieldtype = "TXT"
  ttl       = var.ttl
  target    = local.spf_apex
}

resource "ovh_domain_zone_record" "dkim_stalwart" {
  zone      = var.zone
  subdomain = "${var.stalwart_dkim_selector}._domainkey"
  fieldtype = "TXT"
  ttl       = var.ttl
  target    = var.stalwart_dkim_txt
}

resource "ovh_domain_zone_record" "dmarc" {
  zone      = var.zone
  subdomain = "_dmarc"
  fieldtype = "TXT"
  ttl       = var.ttl
  # Start at p=none; move to quarantine then reject after rua review.
  target = "v=DMARC1; p=none; rua=${var.dmarc_rua}; ruf=${var.dmarc_rua}; fo=1; adkim=s; aspf=s"
}

# Autoconfig / autodiscover (clients). Values are hostnames, not secrets.
resource "ovh_domain_zone_record" "autoconfig" {
  zone      = var.zone
  subdomain = "autoconfig"
  fieldtype = "CNAME"
  ttl       = var.ttl
  target    = "${var.mail_hostname}."
}

resource "ovh_domain_zone_record" "autodiscover" {
  zone      = var.zone
  subdomain = "autodiscover"
  fieldtype = "CNAME"
  ttl       = var.ttl
  target    = "${var.mail_hostname}."
}

# MTA-STS: policy is served over HTTPS at https://mta-sts.<domain>/.well-known/mta-sts.txt
resource "ovh_domain_zone_record" "a_mta_sts" {
  zone      = var.zone
  subdomain = "mta-sts"
  fieldtype = "A"
  ttl       = var.ttl
  target    = var.ipv4
}

resource "ovh_domain_zone_record" "mta_sts_txt" {
  zone      = var.zone
  subdomain = "_mta-sts"
  fieldtype = "TXT"
  ttl       = var.ttl
  target    = "v=STSv1; id=${var.mta_sts_id}"
}

resource "ovh_domain_zone_record" "tls_rpt" {
  zone      = var.zone
  subdomain = "_smtp._tls"
  fieldtype = "TXT"
  ttl       = var.ttl
  target    = "v=TLSRPTv1; rua=${var.dmarc_rua}"
}

# --- Transactional subdomain (em.) — Brevo sends; never use the apex for app mail ---
resource "ovh_domain_zone_record" "spf_em" {
  zone      = var.zone
  subdomain = local.em_sub
  fieldtype = "TXT"
  ttl       = var.ttl
  target    = local.spf_em
}

resource "ovh_domain_zone_record" "dkim_em_brevo" {
  zone      = var.zone
  subdomain = var.brevo_em_dkim_host
  fieldtype = "TXT"
  ttl       = var.ttl
  target    = var.brevo_em_dkim_value
}

resource "ovh_domain_zone_record" "dmarc_em" {
  zone      = var.zone
  subdomain = "_dmarc.${local.em_sub}"
  fieldtype = "TXT"
  ttl       = var.ttl
  target    = "v=DMARC1; p=none; rua=${var.dmarc_rua}; adkim=s; aspf=s"
}

# --- Marketing subdomain (news.) — Brevo campaigns only ---
resource "ovh_domain_zone_record" "spf_news" {
  zone      = var.zone
  subdomain = local.news_sub
  fieldtype = "TXT"
  ttl       = var.ttl
  target    = local.spf_news
}

resource "ovh_domain_zone_record" "dkim_news_brevo" {
  zone      = var.zone
  subdomain = var.brevo_news_dkim_host
  fieldtype = "TXT"
  ttl       = var.ttl
  target    = var.brevo_news_dkim_value
}

resource "ovh_domain_zone_record" "dmarc_news" {
  zone      = var.zone
  subdomain = "_dmarc.${local.news_sub}"
  fieldtype = "TXT"
  ttl       = var.ttl
  target    = "v=DMARC1; p=none; rua=${var.dmarc_rua}; adkim=s; aspf=s"
}

# CAA: restrict issuance to Let's Encrypt (Caddy). TODO: confirm you do not need other CAs.
resource "ovh_domain_zone_record" "caa" {
  zone      = var.zone
  subdomain = ""
  fieldtype = "CAA"
  ttl       = var.ttl
  target    = "0 issue \"letsencrypt.org\""
}
