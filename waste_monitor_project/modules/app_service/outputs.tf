output "name" {
  description = "App Service name"
  value       = azurerm_linux_web_app.this.name
}

output "location" {
  description = "App Service location"
  value       = azurerm_linux_web_app.this.location
}

output "id" {
  description = "App Service ID"
  value       = azurerm_linux_web_app.this.id
}