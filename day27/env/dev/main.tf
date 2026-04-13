
module "resource_group" {
  source = "../../../day27/modules/resource-group"

  name  = var.resource_group_name
  location = var.location
  tags     = local.common_tags
}

# # Log Analytics & Application Insights
module "monitoring" {
  source = "../../../day27/modules/monitoring"

  name                = var.monitoring_name
  resource_group_name = module.resource_group.name
  location            = var.location
}

module "app_service" {
  source = "../../../day27/modules/linux_web_app"

  name        = var.app_service_name
  plan_name   = var.app_service_plan_name
  app_settings = var.app_service_app_settings
  resource_group_name = module.resource_group.name
  location            = var.location
  tags                = local.common_tags
}

module "storage_account" {
  source = "../../../day27/modules/storage-account"

  name                = var.storage_account_name
  resource_group_name = module.resource_group.name
  location            = var.location
  tags                = local.common_tags
}

module "function_app" {
  source = "../../../day27/modules/function"

  function_name       = var.function_app_name
  resource_group_name = module.resource_group.name
  location            = var.location

  app_settings = {
    "AzureWebJobsStorage"       = module.storage_account.primary_connection_string
    "FUNCTIONS_WORKER_RUNTIME" = var.function_app_worker_runtime
  }
  storage_account = {
    name               = module.storage_account.name
    id                 = module.storage_account.id
    container_name     = var.function_storage_container_name
    primary_access_key = module.storage_account.primary_access_key
  }
  tags                = local.common_tags
}

#PostgreSQL Flexible Server

#Azure Web App for FastAPI

#Azure Web App for Frontend Next.js application