output "name" {
  value = azurerm_iothub.this.name
}

output "hostname" {
  value = azurerm_iothub.this.hostname
}

output "id" {
  value = azurerm_iothub.this.id
}

output "primary_key" {
  value     = data.azurerm_iothub_shared_access_policy.this.primary_key
  sensitive = true
}

output "secondary_key" {
  value     = data.azurerm_iothub_shared_access_policy.this.secondary_key
  sensitive = true
}

output "policy" {
  value = {
    name = data.azurerm_iothub_shared_access_policy.this.name
    primary_key = data.azurerm_iothub_shared_access_policy.this.primary_key
    secondary_key = data.azurerm_iothub_shared_access_policy.this.secondary_key
  }
  sensitive = true
}