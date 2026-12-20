# Stalwart objects as code.
#
# TODO: verify every resource and attribute against the current flungo/stalwart
# provider documentation. Names below follow the repository brief (domains,
# accounts, aliases, lists) and MUST be confirmed before `terraform apply`.
# If a resource does not exist, manage the equivalent via the Stalwart admin
# API / CLI and keep this file as the intended source of truth.
#
# Passwords are NOT set here. Create mailbox secrets in the password manager
# and set them out-of-band (admin UI or a sealed secret workflow).

resource "stalwart_domain" "primary" {
  # TODO: confirm argument is `name` vs `domain`.
  name = var.domain
}

resource "stalwart_domain" "transactional" {
  name = var.transactional_fqdn
}

resource "stalwart_domain" "marketing" {
  name = var.marketing_fqdn
}

resource "stalwart_account" "shared" {
  for_each = { for m in var.mailboxes : m.local_part => m }

  # TODO: confirm account identifier shape (`name`, `email`, or `local_part` + domain).
  name        = "${each.value.local_part}@${var.domain}"
  description = each.value.description
  # type / quota / secrets: TODO verify. Do not invent a password field value.
}

resource "stalwart_alias" "role" {
  for_each = { for a in var.aliases : a.local_part => a }

  # TODO: confirm alias resource schema.
  name         = "${each.value.local_part}@${var.domain}"
  destinations = each.value.destinations
}

resource "stalwart_list" "managed" {
  for_each = { for l in var.lists : l.local_part => l }

  # TODO: confirm list resource exists in the provider version you pin.
  name    = "${each.value.local_part}@${var.domain}"
  members = each.value.members
}
