variable "location" {
    description = "The Azure region to deploy resources in"
    type        = string
    default     = "eastus"
  
}

variable "environment" {
    description = "current environment"
    type = string
}