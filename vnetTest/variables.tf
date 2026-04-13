variable "subscription_id" {
  description = "Azure subscription ID used by the provider"
  type        = string
}

variable "tenant_id" {
  description = "Azure tenant ID used by the provider"
  type        = string
}

variable "location" {
  description = "Azure region to deploy resources in"
  type        = string
}

variable "environment" {
  description = "Deployment environment name"
  type        = string
}

variable "suffix" {
  description = "Naming suffix for environment-specific resources"
  type        = string
}

variable "resource_group_name_pattern" {
  description = "Resource group name"
  type        = string
}

variable "vnet_name" {
  description = "Virtual network name"
  type        = string
}

variable "vnet_address_space" {
  description = "Address space for the virtual network"
  type        = list(string)

  validation {
    condition     = length(var.vnet_address_space) > 0
    error_message = "vnet_address_space must contain at least one CIDR block."
  }
}

variable "subnets" {
  description = "Map of subnets to create"
  type = map(object({
    address_prefixes = list(string)
    number_of_ip_addresses = string
  }))

  validation {
    condition     = length(var.subnets) > 0
    error_message = "subnets must include at least one subnet definition."
  }
}

variable "common_tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
}

variable "enable_peering" {
  description = "Whether to create VNet peering from the local VNet to a remote VNet"
  type        = bool
  default     = false
}

variable "remote_vnet_name" {
  description = "Remote VNet name used for peering when enable_peering is true"
  type        = string
  default     = ""

  validation {
    condition     = !var.enable_peering || length(trim(var.remote_vnet_name)) > 0
    error_message = "remote_vnet_name must be set when enable_peering is true."
  }
}

variable "remote_vnet_id" {
  description = "Remote VNet resource ID used for peering when enable_peering is true"
  type        = string
  default     = ""

  validation {
    condition     = !var.enable_peering || length(trim(var.remote_vnet_id)) > 0
    error_message = "remote_vnet_id must be set when enable_peering is true."
  }
}