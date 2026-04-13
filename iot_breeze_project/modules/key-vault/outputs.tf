output "name" {
  value = azurerm_key_vault.this.name
}

output "uri" {
  value = azurerm_key_vault.this.vault_uri
}

output "id" {
  value = azurerm_key_vault.this.id
}

output "rbac_enabled" {
  value = azurerm_key_vault.this.enable_rbac_authorization
}

# output "secret_ids" {
#   value = {
#     for k, secret in azurerm_key_vault_secret.this : k => secret.id
#   }
#   sensitive = true
# }

# output "secret_versionless_ids" {
#   value = {
#     for k, secret in azurerm_key_vault_secret.this : k => secret.versionless_id
#   }
#   sensitive = true
# }

# output "secret_values" {
#   value = {
#     for k, secret in azurerm_key_vault_secret.this : k => secret.value
#   }
#   sensitive = true
# }

# output "role_assignments" {
#   value = {
#     current_user_secrets_officer = try(azurerm_role_assignment.current_user_secrets_officer[0].id, null)
#     current_user_reader          = try(azurerm_role_assignment.current_user_reader[0].id, null)
#     # stream_analytics_secrets_user = values(azurerm_role_assignment.stream_analytics_secrets_user)[*].id
#     # stream_analytics_reader       = values(azurerm_role_assignment.stream_analytics_reader)[*].id
#   }
# }