output "zone_id" {
  value = azurerm_private_dns_zone.this.id
}

output "virtual_network_link_id" {
  value = azurerm_private_dns_zone_virtual_network_link.this.id
}
