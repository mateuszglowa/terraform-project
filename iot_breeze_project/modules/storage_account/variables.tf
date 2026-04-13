variable "storage_account_name" {
  type        = string
  description = "Name of the Stream Analytics job"
}

variable "resource_group_name" {
  type        = string
  description = "Resource group name where the job will be created"
}

variable "location" {
  type        = string
  description = "Azure location"
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to the Stream Analytics job"
  default     = {}
}

variable "account_replication_type" {
  type        = string
  description = "The replication type for the storage account"
  default     = "LRS"
}

variable "account_tier" {
  type        = string
  description = "The performance tier for the storage account"
  default     = "Standard"
}