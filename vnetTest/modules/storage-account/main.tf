resource "azurerm_storage_account" "this" {
  name                     = var.name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type

  access_tier = var.access_tier

  tags = var.tags
}

# Diagnostic Settings for Blob Storage
resource "azurerm_monitor_diagnostic_setting" "storage_blob" {
  count                          = var.log_analytics_workspace_id != null ? 1 : 0
  name                           = "storage-blob-diagnostics"
  target_resource_id             = "${azurerm_storage_account.this.id}/blobServices/default"
  log_analytics_workspace_id     = var.log_analytics_workspace_id

  enabled_log {
    category = "StorageRead"
  }

  enabled_log {
    category = "StorageWrite"
  }

  enabled_log {
    category = "StorageDelete"
  }

  enabled_metric {
    category = "Transaction"
  }

  enabled_metric {
    category = "Capacity"
  }
}

