output "ipv4" {
  value = module.vps.ipv4
}

output "mail_hostname" {
  value = var.mail_hostname
}

output "webmail_hostname" {
  value = var.webmail_hostname
}

output "transactional_fqdn" {
  value = local.transactional_fqdn
}

output "marketing_fqdn" {
  value = local.marketing_fqdn
}

output "shared_mailboxes" {
  value = module.stalwart.mailbox_addresses
}

output "admin_ssh_cidrs" {
  value     = var.admin_ssh_cidrs
  sensitive = false
}
