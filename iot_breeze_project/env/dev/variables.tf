variable "project_name" {
  description = "Project name for resource naming"
  type        = string
  default     = "iotbreeze"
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

variable "iot_hub_sku_name" {
  description = "IoT Hub SKU (S1, S2, S3, B1, B2, B3)"
  type        = string
  default     = "S1"
}

variable "iot_hub_sku_capacity" {
  description = "Number of IoT Hub units"
  type        = number
  default     = 1
}

variable "iot_hub_consumer_group_name" {
  description = "IoT Hub consumer group name"
  type        = string
  default     = "telemetry-consumer"
}
variable "postgres_database_name" {
  description = "PostgreSQL database name"
  type        = string
  default     = "iotbreezedb"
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