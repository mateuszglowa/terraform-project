variable "resource_group_name" {
  description = "Name of the Resource Group"
  type        = string
}
variable "location" {
  description = "Resource Group Location"
  type        = string
}

variable "client_id" {
  description = "Service Principal Client ID for AKS Cluster"
  type        = string
}

variable "client_secret" {
  description = "Service Principal Client Secret for AKS Cluster"
  type        = string
  sensitive   = true
}
variable "aks_cluster_name" {
  description = "Name of the AKS Cluster"
  type        = string
}

variable "ssh_public_key" {
  description = "OpenSSH-formatted public key used for AKS node access"
  type        = string
}

variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}

variable "node_pool_zones" {
  description = "Availability zones for the AKS default node pool. Leave empty to deploy without zones."
  type        = list(string)
  default     = []
}

variable "oidc_issuer_enabled" {
  description = "Enable the OIDC issuer URL. Required for Workload Identity / federated credential scenarios."
  type        = bool
  default     = false
}

variable "node_pool_max_surge" {
  description = "Maximum number or percentage of nodes that can be added during an upgrade (e.g. \"10%\" or \"1\")."
  type        = string
  default     = "10%"
}

variable "kubernetes_version" {
  description = "Kubernetes version for the AKS cluster. If not specified, the latest available version will be used."
  type        = string
  default     = ""
  
}