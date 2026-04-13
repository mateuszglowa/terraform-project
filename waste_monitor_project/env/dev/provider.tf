terraform {
    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
            version = "~> 4.8.0"
        }
        random = {
            source = "hashicorp/random"
            version = "~> 3.4.3"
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

    subscription_id = "75e8aac1-d90c-4d46-b9af-e73a819a4968"
    tenant_id = "4ce7bca3-7d98-4d2d-afb5-a9bbc223460e"
}