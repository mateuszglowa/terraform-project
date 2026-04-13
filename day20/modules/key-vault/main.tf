# Azure Linux Web App resource
data "azuread_client_config" "current" {}

resource "azurerm_key_vault" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  tenant_id           = data.azuread_client_config.current.tenant_id
  tags                = var.tags

  sku_name = "standard"

  soft_delete_retention_days = 7
  purge_protection_enabled  = false

  access_policy {
    tenant_id = data.azuread_client_config.current.tenant_id
    object_id = data.azuread_client_config.current.object_id

      key_permissions = [
        "Get",
        "Create",
      ]

      secret_permissions = [
        "Get",
        "Set",
        "Delete",
        "List",
        "Purge",
      ]

      storage_permissions = [
        "Get",
        "Set",
      ]
  }
}