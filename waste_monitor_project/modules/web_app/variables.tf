variable "web_app_name" {
  description = "Web App Name"
  type        = string
}

variable "resource_group_name" {
  description = "Resource Group Name"
  type        = string
}

variable "location" {
  description = "Resource Group Location"
  type        = string
}

variable "app_service_plan_id" {
  description = "App Service Plan ID"
  type        = string
}

variable "python_version" {
  description = "Python Version for Linux Web App"
  type        = string
  default     = "3.11"
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}