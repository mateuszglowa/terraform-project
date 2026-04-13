
variable "environment" {
  description = "The environment type for the resources"
  type = string
  default = "staging"

  validation {
    condition     = contains(["development", "staging", "production"], var.environment)
    error_message = "The environment must be one of 'development', 'staging', or 'production'."
  }
}

locals {
  common_tags = {
    owner      = "team-xyz"
  }
}

resource "azurerm_resource_group" "example" {
  name     = "example-resources"
  location = "West Europe"
}

resource "azurerm_storage_account" "example" {
 
  name                     = "saday04terraformdemomgx"  # must be between 3 and 24 characters in length and may contain numbers and lowercase letters only
  resource_group_name      = azurerm_resource_group.example.name
  location                 = azurerm_resource_group.example.location # implicit dependency
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = var.environment
    owner       = local.common_tags.owner
  }
}

output "storage_account_name" {
  description = "The name of the storage account"
  value       = azurerm_storage_account.example.name
}