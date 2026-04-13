variable "location" {
  description = "The location for the resources"
  type        = string
  default     = "westus"
}

variable "environment" {
  description = "The environment type for the resources"
  type        = string
  default     = "development"

  validation {
    condition     = contains(["development", "staging", "production"], var.environment)
    error_message = "The environment must be one of 'development', 'staging', or 'production'."
  }
}
variable "resource_tags" {
  description = "A map of tags to assign to resources"
  type        = map(string)
  default = {
    owner      = "MG"
    managed_by = "terraform"
    department = "devops"
  }
}

variable "network_config" {
    description = "Configuration for the virtual network"
    type = tuple([ string, string, string, number ])
    default = [ "10.0.0.0/16", "10.0.1.0", "10.0.2.0", 24]
}

#only unique values allowed (list cannot have duplicates)
variable "vm_allowed_values" {
  description = "Allowed VM sizes"
  type        = set(string)
  default     = ["Standard_B1s", "Standard_B2s", "Standard_D2s_v3"]
}