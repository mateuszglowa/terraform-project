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
      
    }
    subscription_id = "e1145372-1c93-4eb7-97ac-0b181bf9967f"
    tenant_id = "0b2d8983-9ba2-491c-9c15-1f2fe1067a24"
}