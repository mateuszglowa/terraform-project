variable "name" {
  description = "Name of the IoT Hub"
  type        = string
}

variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region for the IoT Hub"
  type        = string
}

variable "sku" {
  description = "The SKU name for the IoT Hub (F1, S1, S2, S3, B1, B2, B3)"
  type        = string
  default     = "F1"
}

variable "capacity" {
  description = "The number of provisioned IoT Hub units"
  type        = number
  default     = 1
}

variable "event_hub_partition_count" {
  description = "Number of Event Hub partitions"
  type        = number
  default     = 2
}

variable "event_hub_retention_in_days" {
  description = "Event Hub retention in days"
  type        = number
  default     = 1
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
