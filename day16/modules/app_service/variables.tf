variable "name" {
  description = "Name of the App Service"
  type        = string
}

variable "plan_name" {
  description = "Name of the App Service Plan"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region for resources"
  type        = string
}

variable "identity_id" {
  description = "ID of the managed identity"
  type        = string
}

variable "app_settings" {
  description = "Application settings map"
  type        = map(string)
}
