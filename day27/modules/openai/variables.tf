variable "name" {
  description = "Name of the Cognitive Services account (OpenAI)."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group in which to create the Cognitive Services account."
  type        = string
}

variable "location" {
  description = "Azure region for the Cognitive Services account."
  type        = string
}

variable "kind" {
  description = "Cognitive Services kind."
  type        = string
  default     = "OpenAI"
}

variable "sku_name" {
  description = "SKU name for the Cognitive Services account."
  type        = string
  default     = "S0"
}

variable "subnet_ids" {
  description = "Optional list of subnet IDs to restrict network access to the Cognitive Services account."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}
