output "primary_domain" {
  value = var.domain
}

output "mailbox_addresses" {
  value = [for m in var.mailboxes : "${m.local_part}@${var.domain}"]
}
