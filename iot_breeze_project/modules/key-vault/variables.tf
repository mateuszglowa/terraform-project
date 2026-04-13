variable "resource_group_name" {
  description = "Resource group name"
  type        = string
}

variable "location" {
  description = "Azure region"
  type        = string
}
variable "tenant_id" {
  description = "Azure tenant ID"
  type        = string
}

variable "name_prefix" {
  description = "Prefix for Key Vault name"
  type        = string
}

variable "enable_rbac_authorization" {
  description = "Enable RBAC authorization for Key Vault"
  type        = bool
  default     = true
}

variable "current_spn_principal_id" {
  description = "Principal ID of current service principal for RBAC assignments"
  type        = string
}

variable "secrets" {
  description = "Map of secrets to store in Key Vault"
  type        = map(string)
  default     = {}
}

# variable "stream_analytics_identity_ids" {
#   description = "List of Stream Analytics managed identity principal IDs"
#   type        = list(string)
#   default     = []
# }

variable "tags" {
  description = "Tags to apply"
  type        = map(string)
}