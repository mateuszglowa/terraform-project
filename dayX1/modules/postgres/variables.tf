variable "name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "admin_password" {
  type      = string
  sensitive = true
}

variable "database_name" {
  type = string
}

variable "sku_name" {
  description = "SKU for the PostgreSQL Flexible Server"
  type        = string
  default     = "B_Standard_B1ms"
}

variable "zone" {
  description = "Availability zone for the PostgreSQL Flexible Server."
  type        = string
  default     = "1"
}

variable "allow_azure_services" {
  type    = bool
  default = true
}

variable "delegated_subnet_id" {
  description = "Optional subnet ID to delegate to the PostgreSQL server (for private networking)."
  type        = string
  default     = ""
}

variable "private_dns_zone_id" {
  description = "Optional Private DNS Zone resource ID to link for private endpoint resolution."
  type        = string
  default     = ""
}

variable "high_availability_mode" {
  description = "High availability mode to configure on the PostgreSQL flexible server."
  type        = string
  default     = "Disabled"
}

variable "public_network_access_enabled" {
  description = "Controls whether the server is reachable via public endpoint."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
