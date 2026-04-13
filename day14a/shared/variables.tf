variable location {
  description = "The Azure region to deploy resources in"
  type        = string
  default     = "eastus"
}

variable environment {
    description = "The environment for the resources"
    type        = string
    default     = "development"
    
    validation {
        condition     = contains(["development", "staging", "production"], var.environment)
        error_message = "The environment must be one of 'development', 'staging', or 'production'."
    }  
}

variable resource_tags {
  description = "A map of tags to assign to resources"
  type        = map(string)
  default = {
    owner      = "MG"
    managed_by = "terraform"
    department = "devops"
  }
}

variable "resource_group_name" {
  type = string
}
variable "location" {
  type = string
}