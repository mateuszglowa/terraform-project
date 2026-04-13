variable "location" {
    description = "The Azure region to deploy resources in"
    type        = string
    default     = "westeurope"
}

variable "environment" {
    description = "current environment"
    type = string
}

variable "rg_name" {
    description = "Resource Group Name"
    type = string
    default = "rg-dev-day16"
}

variable "log_analytics_name" {
    description = "Log Analytics Workspace Name"
    type = string
    default = "law-dev-shared"
}
