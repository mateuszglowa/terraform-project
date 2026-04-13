variable "project_name" {
  description = "Project name for resource naming"
  type        = string
  default     = "costmon"
}

variable "environment" {
  description = "Current environment"
  type        = string
  default     = "dev"
}

variable "location" {
  description = "The Azure region to deploy resources in"
  type        = string
  default     = "westeurope"
}

variable "postgres_database_name" {
  description = "PostgreSQL database name"
  type        = string
  default     = "costdb"
}

variable "postgres_admin_username" {
  description = "PostgreSQL admin username"
  type        = string
  sensitive   = true
}

variable "postgres_admin_password" {
  description = "PostgreSQL admin password"
  type        = string
  sensitive   = true
}