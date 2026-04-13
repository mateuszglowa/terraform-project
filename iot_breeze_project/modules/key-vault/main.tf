# Azure Linux Web App resource

resource "azurerm_key_vault" "this" {
  name                = "kv-${var.name_prefix}"
  location            = var.location
  resource_group_name = var.resource_group_name
  tenant_id           = var.tenant_id
  sku_name = "standard"
  soft_delete_retention_days = 7

  # Enable RBAC authorization
  enable_rbac_authorization = var.enable_rbac_authorization
  
  # Disable access policies - we're using RBAC only
  # No access_policies block is specified
  enabled_for_deployment          = true
  enabled_for_template_deployment = true
  enabled_for_disk_encryption     = true

  purge_protection_enabled = false

  network_acls {
    default_action = "Allow"
    bypass         = "AzureServices"
  }
  tags = var.tags
}


# # RBAC role assignments for current spn
# resource "azurerm_role_assignment" "current_spn_secrets_officer" {
#   count = var.enable_rbac_authorization ? 1 : 0
  
#   scope                = azurerm_key_vault.this.id
#   role_definition_name = "Key Vault Secrets Officer"
#   principal_id         = var.current_spn_principal_id
  
#   description = "Allow current service principal to manage secrets in Key Vault"
# }

# resource "azurerm_role_assignment" "current_spn_reader" {
#   count = var.enable_rbac_authorization ? 1 : 0
  
#   scope                = azurerm_key_vault.this.id
#   role_definition_name = "Key Vault Reader"
#   principal_id         = var.current_spn_principal_id
  
#   description = "Allow current service principal to read Key Vault configuration"
# }

# RBAC role assignments for Stream Analytics
# resource "azurerm_role_assignment" "stream_analytics_secrets_user" {
#   for_each = var.enable_rbac_authorization ? toset(var.stream_analytics_identity_ids) : []
  
#   scope                = azurerm_key_vault.this.id
#   role_definition_name = "Key Vault Secrets User"
#   principal_id         = each.value
  
#   description = "Allow Stream Analytics to read secrets from Key Vault"
# }

# resource "azurerm_role_assignment" "stream_analytics_reader" {
#   for_each = var.enable_rbac_authorization ? toset(var.stream_analytics_identity_ids) : []
  
#   scope                = azurerm_key_vault.this.id
#   role_definition_name = "Key Vault Reader"
#   principal_id         = each.value
  
#   description = "Allow Stream Analytics to read Key Vault configuration"
# }

# Store secrets in Key Vault
# resource "azurerm_key_vault_secret" "this" {
#   for_each = var.secrets
  
#   name         = each.key
#   value        = each.value
#   key_vault_id = azurerm_key_vault.this.id

#   depends_on = [
#     azurerm_role_assignment.current_user_secrets_officer
#   ]

#   tags = var.tags
# }