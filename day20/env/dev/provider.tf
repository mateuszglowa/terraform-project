terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.62.1"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.4.3"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 2.0"
    }
     local = {
      source  = "hashicorp/local"
      version = "~> 2.1.0"
    }
  }
  required_version = ">=1.9.0"
}

provider "azurerm" {
  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
  }

  subscription_id = var.subscription_id
  tenant_id       = var.tenant_id
}