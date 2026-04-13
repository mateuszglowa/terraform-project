output "resource_group" {
  description = "Resource Group information"
  value = {
    name     = module.resource_group.name
    location = module.resource_group.location
    id       = module.resource_group.id
  }
}

output "iot_hub" {
  description = "IoT Hub information"
  value = {
    name           = module.iot_hub.name
    hostname       = module.iot_hub.hostname
    id             = module.iot_hub.id
  }
}

# output "monitoring_workspace_id" {
#   description = "Log Analytics Workspace ID"
#   value       = module.monitoring.workspace_id
# }

output "key_vault_id" {
  description = "Key Vault ID"
  value       = module.key_vault.id
}
