variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region for resources"
  type        = string
}

variable "vnet_name" {
  description = "Name of the virtual network"
  type        = string
}

# variable "vnet_address_space" {
#   description = "Address space for the virtual network"
#   type        = list(string)
# }

variable "subnets" {
  description = "Map of subnets to create"
  type = map(object({
    address_prefixes = list(string)
    number_of_ip_addresses = string
  }))
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}

variable "address_pool_id" {
  description = "ID for the IP address pool (optional)"
  type        = string
  default     = null
}

variable "number_of_ip_addresses" {
  description = "Number of IP addresses in the pool (optional)"
  type        = string
  default     = null
  }

