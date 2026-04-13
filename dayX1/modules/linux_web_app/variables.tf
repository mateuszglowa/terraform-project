variable "name" {
  description = "Name of the App Service"
  type        = string
}

variable "plan_name" {
  description = "Name of the App Service Plan to create (ignored if service_plan_id is provided)."
  type        = string
  default     = ""
}

variable "service_plan_id" {
  description = "Optional existing App Service Plan ID to use instead of creating a new one."
  type        = string
  default     = ""
}

variable "sku_name" {
  description = "SKU for the App Service Plan."
  type        = string
  default     = "S1"
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region for resources"
  type        = string
}

variable "app_settings" {
  description = "Application settings map"
  type        = map(string)
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}

variable "public_network_access_enabled" {
  description = "Whether the App Service should be accessible over the public internet."
  type        = bool
  default     = true
}

variable "always_on" {
  description = "Whether the App Service should be always on."
  type        = bool
  default     = false
}

variable "identity_type" {
  description = "Managed identity type for the App Service (e.g., SystemAssigned)."
  type        = string
  default     = "SystemAssigned"
}

variable "application_stack" {
  description = "Application stack configuration; set either python_version or node_version."
  type        = map(string)
  default     = {
    python_version = "3.11"
  }
}
