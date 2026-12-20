# OVH VPS-1 (2 vCPU / 4 GB / 40 GB NVMe) is normally ordered in the OVHcloud
# control panel. Many OVH accounts cannot create a VPS purely from Terraform.
# This module therefore *reads* the existing VPS and documents the import path.
#
# TODO: verify against current OVH Terraform provider docs:
#   - data source name (`ovh_vps` vs another)
#   - whether `ovh_vps` can be managed as a resource in your region
#   - network firewall / Edge Network Firewall resource names

data "ovh_vps" "mail" {
  service_name = var.vps_service_name
}

# Optional: keep a local check that the operator-supplied IPv4 matches inventory.
# Uncomment after confirming the attribute name on data.ovh_vps.
#
# check "ipv4_matches" {
#   assert {
#     condition     = contains(data.ovh_vps.mail.ips, var.ipv4)
#     error_message = "Supplied ipv4 does not match the OVH VPS inventory."
#   }
# }

# Reverse DNS (PTR) — some accounts use ovh_ip_reverse, others a dedicated IP resource.
# TODO: verify the correct resource for VPS IPv4 reverse in current OVH docs.
#
# resource "ovh_ip_reverse" "mail" {
#   ip           = "${var.ipv4}/32"
#   reverse      = "mail.hallandhost.co.uk."
# }
#
# Until the resource is confirmed, set PTR in the OVH panel and record it in dns/PTR-CHECKLIST.md.
