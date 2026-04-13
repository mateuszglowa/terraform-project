variable "location" {
  description = "The Azure region to deploy resources in"
  type        = string
  default     = "eastus"
}

variable "environment" {
    description = "The environment for the resources"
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

variable "storage_account_names" {
    description = "The names of the Storage Accounts to create"
    type        = set(string)
    default     = ["day09storageacctmgx0","day09storageacctmgx1"]
}