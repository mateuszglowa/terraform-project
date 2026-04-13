# main.tf - Azure Infrastructure for Next.js + FastAPI + PostgreSQL

terraform {
  required_version = ">= 1.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

# Resource Group
resource "azurerm_resource_group" "main" {
  name     = "rg-goalplanner-${var.environment}"
  location = var.location
}

# Networking
resource "azurerm_virtual_network" "main" {
  name                = "vnet-goalplanner-${var.environment}"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  address_space       = ["10.0.0.0/16"]
}

resource "azurerm_subnet" "services" {
  name                 = "snet-services"
  resource_group_name  = azurerm_resource_group.main.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = ["10.0.1.0/24"]
  
  delegation {
    name = "delegation"
    service_delegation {
      name = "Microsoft.Web/serverFarms"
      actions = ["Microsoft.Network/virtualNetworks/subnets/action"]
    }
  }
}

# PostgreSQL Flexible Server
resource "azurerm_postgresql_flexible_server" "main" {
  name                   = "psql-goalplanner-${var.environment}"
  resource_group_name    = azurerm_resource_group.main.name
  location               = azurerm_resource_group.main.location
  version                = "14"
  administrator_login    = var.db_admin_username
  administrator_password = var.db_admin_password
  zone                   = "1"
  
  storage_mb = 32768
  sku_name   = "B_Standard_B1ms" # Burstable for dev, use GP_* for prod
  
  delegated_subnet_id = azurerm_subnet.services.id
  private_dns_zone_id = azurerm_private_dns_zone.postgres.id
  
  high_availability {
    mode = "ZoneRedundant" # For production
  }
  
  tags = var.tags
}

# App Service Plan
resource "azurerm_service_plan" "main" {
  name                = "asp-goalplanner-${var.environment}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  os_type             = "Linux"
  sku_name            = "B1" # Basic for dev, S1/P1v2 for prod
}

# Next.js App Service
resource "azurerm_linux_web_app" "nextjs" {
  name                = "app-nextjs-${var.environment}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_service_plan.main.location
  service_plan_id     = azurerm_service_plan.main.id
  
  site_config {
    application_stack {
      node_version = "18-lts"
    }
    always_on = var.environment == "prod" ? true : false
    
    application_settings = {
      "WEBSITE_NODE_DEFAULT_VERSION" = "18-lts"
      "SCM_DO_BUILD_DURING_DEPLOYMENT" = "true"
      "NEXT_PUBLIC_API_URL" = azurerm_linux_web_app.fastapi.default_hostname
    }
  }
  
  identity {
    type = "SystemAssigned"
  }
  
  tags = var.tags
}

# FastAPI App Service
resource "azurerm_linux_web_app" "fastapi" {
  name                = "app-fastapi-${var.environment}"
  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_service_plan.main.location
  service_plan_id     = azurerm_service_plan.main.id
  
  site_config {
    application_stack {
      python_version = "3.11"
    }
    always_on = var.environment == "prod" ? true : false
    
    application_settings = {
      "DATABASE_URL" = azurerm_postgresql_flexible_server.main.fqdn
      "AZURE_OPENAI_ENDPOINT" = azurerm_cognitive_account.openai.endpoint
    }
  }
  
  identity {
    type = "SystemAssigned"
  }
  
  tags = var.tags
}

# Azure OpenAI
resource "azurerm_cognitive_account" "openai" {
  name                = "cog-openai-${var.environment}"
  location            = "eastus2" # Where OpenAI is available
  resource_group_name = azurerm_resource_group.main.name
  kind                = "OpenAI"
  sku_name            = "S0"
  
  network_acls {
    default_action = "Deny"
    virtual_network_rules {
      subnet_id = azurerm_subnet.services.id
    }
  }
  
  tags = var.tags
}

# Private DNS for PostgreSQL
resource "azurerm_private_dns_zone" "postgres" {
  name                = "postgres.database.azure.com"
  resource_group_name = azurerm_resource_group.main.name
}

resource "azurerm_private_dns_zone_virtual_network_link" "postgres" {
  name                  = "postgres-vnet-link"
  resource_group_name   = azurerm_resource_group.main.name
  private_dns_zone_name = azurerm_private_dns_zone.postgres.name
  virtual_network_id    = azurerm_virtual_network.main.id
  registration_enabled  = false
}