variable "suffix" {
    description = "Suffix for all resources"
    type        = string
}

variable "location" {
    description = "The Azure region to deploy resources in"
    type        = string
    default     = "westeurope"
}

variable "subscription_id" {
    description = "Azure Subscription ID to deploy resources into"
    type        = string
}

variable "tenant_id" {
    description = "Azure Tenant ID to use for authentication"
    type        = string
}

variable "environment" {
    description = "current environment"
    type = string
}

variable "resource_group_name" {
    description = "Full name of the Azure Resource Group"
    type        = string
}


variable "service_principal_name" {
    description = "Name of the Service Principal to create for AKS authentication"
    type        = string
}

variable "aks_cluster_name" {
    description = "Name of the AKS Cluster to create"
    type        = string
}

variable "key_vault_name" {
    description = "Name of the Key Vault to create"
    type        = string
}

variable "aks_version" {
    description = "Kubernetes version for the AKS cluster. If not specified, the latest available version will be used."
    type        = string
    default     = ""
}