output "service_name" {
  value = var.vps_service_name
}

output "ipv4" {
  value = var.ipv4
}

output "vps_display" {
  value = try(data.ovh_vps.mail.display_name, var.display_name)
}
