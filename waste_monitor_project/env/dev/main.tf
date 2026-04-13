# Resource Group
module "resource_group" {
  source = "../../modules/resource_group"

  name     = "${local.resource_prefix}-rg"
  location = var.location
}

# User-assigned Managed Identity
module "identity" {
  source = "../../modules/identity"

  name                = "${local.resource_prefix}-identity"
  resource_group_name = module.resource_group.name
  location            = var.location
  depends_on = [module.resource_group]
}

# Key Vault
module "key_vault" {
  source = "../../modules/key_vault"

  name                = "${local.resource_prefix}-kv"
  resource_group_name = module.resource_group.name
  location            = var.location
  tenant_id           = data.azurerm_client_config.current.tenant_id
  #object_id           = module.identity.principal_id
  depends_on = [module.resource_group]
}

# PostgreSQL Flexible Server
module "postgres" {
  source = "../../modules/postgres"

  name                = "${local.resource_prefix}-pg"
  resource_group_name = module.resource_group.name
  location            = var.location

  database_name = var.postgres_database_name
  admin_username = var.postgres_admin_username
  admin_password = var.postgres_admin_password
  depends_on = [module.resource_group]
}

# Log Analytics & Application Insights
module "monitoring" {
  source = "../../modules/monitoring"

  name                = "${local.resource_prefix}-mon"
  resource_group_name = module.resource_group.name
  location            = var.location
  depends_on = [module.resource_group]
}

# Azure Functions (Data Collector & Analyzer)
module "function_app" {
  source = "../../modules/function_app"

  function_app_name   = "${local.resource_prefix}-func"
  resource_group_name = module.resource_group.name
  location            = var.location
  storage_account_name = "${replace(local.resource_prefix, "-", "")}funcsa"
  plan_name           = "${local.resource_prefix}-plan"

  identity_id          = module.identity.id

  app_settings = {
    POSTGRES_HOST     = module.postgres.fqdn
    POSTGRES_DB       = var.postgres_database_name
    POSTGRES_USER     = var.postgres_admin_username
    POSTGRES_PASSWORD = var.postgres_admin_password
    APPINSIGHTS_INSTRUMENTATION_KEY = module.monitoring.instrumentation_key
  }
  depends_on = [module.resource_group]

}

# FastAPI App Service (REST API Backend)
module "app_service" {
  source = "../../modules/app_service"

  name                = "${local.resource_prefix}-api"
  resource_group_name = module.resource_group.name
  location            = var.location
  plan_name           = "${local.resource_prefix}-plan"

  identity_id          = module.identity.id

  app_settings = {
    POSTGRES_HOST     = module.postgres.fqdn
    POSTGRES_DB       = var.postgres_database_name
    POSTGRES_USER     = var.postgres_admin_username
    POSTGRES_PASSWORD = var.postgres_admin_password
    APPINSIGHTS_INSTRUMENTATION_KEY = module.monitoring.instrumentation_key
  }
  depends_on = [module.resource_group]
}

# Current subscription context
data "azurerm_client_config" "current" {}