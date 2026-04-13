variable "name" {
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

variable "streaming_units" {
  type        = number
  description = "Number of streaming units"
  default     = 10
}

variable "sku_name" {
  type        = string
  description = "SKU name for the job (e.g., StandardV2)"
  default     = "StandardV2"
}

variable "compatibility_level" {
  type        = string
  description = "Compatibility level for the job"
  default     = "1.2"
}

variable "data_locale" {
  type        = string
  description = "Data locale for the job"
  default     = "en-GB"
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to the Stream Analytics job"
  default     = {}
}

variable "transformation_query" {
  type        = string
  description = "The transformation query for the Stream Analytics job"
}

variable "job_type" {
  type        = string
  description = "The type of the Stream Analytics job. Possible values are 'Cloud' and 'Edge'."
  default     = "Cloud"
}

variable "content_storage_policy" {
  type        = string
  description = "The content storage policy. Possible values are 'Enabled' and 'Disabled'."
  default     = "Enabled"
}

variable "cluster_name" {
  type        = string
  description = "The name of the Stream Analytics cluster."
  default     = null
}

variable "events_late_arrival_max_delay_in_seconds" {
  type        = number
  description = "The maximum tolerable delay in seconds where events arriving late could be included."
  default     = 5
}

variable "events_out_of_order_max_delay_in_seconds" {
  type        = number
  description = "The maximum tolerable delay in seconds where out-of-order events can be adjusted."
  default     = 0
}

variable "events_out_of_order_policy" {
  type        = string
  description = "The policy to apply to events that arrive out of order. Possible values are 'Adjust' and 'Drop'."
  default     = "Adjust"
}

variable "output_error_policy" {
  type        = string
  description = "The policy to apply to output errors. Possible values are 'Stop' and 'Drop'."
  default     = "Stop"
}

variable "identity" {
  type        = any
  description = "An identity block as defined by azurerm_stream_analytics_job."
  default     = null
}

variable "timeout_action" {
  type        = string
  description = "The action to take when a timeout occurs."
  default     = null
}

variable "functions" {
  type        = any
  description = "A list of function blocks for the job."
  default     = null
}

variable "inputs" {
  type        = any
  description = "A list of input blocks for the job."
  default     = null
}

variable "outputs" {
  type        = any
  description = "A list of output blocks for the job."
  default     = null
}

variable "diagnostics" {
  type        = any
  description = "A diagnostics block for the job."
  default     = null
}

variable "authentication_mode" {
  type        = string
  description = "The authentication mode for the job's storage account. Possible values are 'AccountKey' and 'Identity'."
  default     = "AccountKey"
}

variable "storage_account_name" {
  type        = string
  description = "The name of the storage account for the job's content storage."
  default     = null
}

variable "storage_account_key" {
  type        = string
  description = "The key of the storage account for the job's content storage."
  default     = null
}

variable "identity_id" {
  type        = string
  description = "The ID of the user assigned identity to use for authentication when authentication_mode is set to 'Identity'."
  default     = null
}