variable "name" {
  description = "The private DNS zone name (e.g., 'postgres.database.azure.com')."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group for the private DNS zone"
  type        = string
}

variable "location" {
  description = "Azure region for the private DNS zone (used for tagging)."
  type        = string
}

variable "virtual_network_id" {
  description = "The virtual network ID to link the private DNS zone to."
  type        = string
}

variable "registration_enabled" {
  description = "Whether virtual machines in the virtual network can register their records in the private DNS zone."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
