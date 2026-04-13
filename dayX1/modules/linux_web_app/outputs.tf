output "service_plan_id" {
  value = var.service_plan_id != "" ? var.service_plan_id : try(azurerm_service_plan.this[0].id, "")
}

output "service_plan_name" {
  value = var.plan_name
}

output "web_app_id" {
  value = azurerm_linux_web_app.this.id
}

output "default_hostname" {
  value = azurerm_linux_web_app.this.default_site_hostname
}