resource "azurerm_log_analytics_workspace" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

resource "azurerm_application_insights" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  workspace_id        = azurerm_log_analytics_workspace.this.id
  application_type    = "web"
}

# resource "azurerm_monitor_smart_detector_alert_rule" "res-0" {
#   description         = "Failure Anomalies notifies you of an unusual rise in the rate of failed HTTP requests or dependency calls."
#   detector_type       = "FailureAnomaliesDetector"
#   enabled             = true
#   frequency           = "PT1M"
#   name                = "Failure Anomalies - iotbreeze-dev-mon"
#   resource_group_name = var.resource_group_name
#   scope_resource_ids  = [azurerm_application_insights.this.id]
#   severity            = "Sev3"
#   tags                = {}
#   action_group {
#     email_subject   = ""
#     ids             = ["/subscriptions/75e8aac1-d90c-4d46-b9af-e73a819a4968/resourceGroups/costmon-dev-rg/providers/Microsoft.Insights/actionGroups/application insights smart detection"]
#     webhook_payload = ""
#   }
# }