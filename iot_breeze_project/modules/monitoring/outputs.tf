output "workspace_id" {
  description = "Log Analytics Workspace ID"
  value       = azurerm_log_analytics_workspace.this.id
}

output "instrumentation_key" {
  description = "Application Insights instrumentation key"
  value       = azurerm_application_insights.this.instrumentation_key
}

output "app_insights_id" {
  description = "Application Insights ID"
  value       = azurerm_application_insights.this.id
}
