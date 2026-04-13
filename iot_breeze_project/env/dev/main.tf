# Get current Azure client configuration
data "azurerm_client_config" "current" {}

data "azuread_service_principal" "current" {
  client_id = data.azurerm_client_config.current.client_id
}

# Resource Group
module "resource_group" {
  source = "../../modules/resource_group"

  name     = "${local.resource_prefix}-rg"
  location = var.location
}
# Azure IoT Hub
module "iot_hub" {
  source = "../../modules/iot_hub"

  name                = "${local.resource_prefix}-iot"
  resource_group_name = module.resource_group.name
  location            = var.location
  sku     = var.iot_hub_sku_name
  capacity = var.iot_hub_sku_capacity
  event_hub_partition_count = 2
  event_hub_retention_in_days = 1
  tags = local.common_tags
}

# Key Vault Module (with RBAC only)
module "key_vault" {
  source = "../../modules/key-vault"
  
  resource_group_name = module.resource_group.name
  location           = module.resource_group.location
  tenant_id          = data.azurerm_client_config.current.tenant_id
  name_prefix        = local.resource_prefix
  
  # RBAC configuration
  enable_rbac_authorization = true
  current_spn_principal_id = data.azuread_service_principal.current.client_id
  
  # Secrets to store
  secrets = {
    "iothub-primarykey"       = module.iot_hub.primary_key
    "iothub-secondarykey"     = module.iot_hub.secondary_key
  }
  
  # Stream Analytics identity will be assigned later
  #stream_analytics_identity_ids = module.stream_analytics.identity_principal_id != null ? [module.stream_analytics.identity_principal_id] : []
  
  tags = local.common_tags
  
  depends_on = [module.iot_hub]
}

# # Log Analytics & Application Insights
module "monitoring" {
  source = "../../modules/monitoring"

  name                = "${local.resource_prefix}-monx"
  resource_group_name = module.resource_group.name
  location            = var.location
}


# # Store inside Azure Key Vault the IoT Hub shared access policy key for Stream Analytics to use
# resource "azurerm_key_vault_secret" "iot_hub_shared_access_policy_key" {
#   name         = "IotHubSharedAccessPolicyKey"
#   value        = module.iot_hub.shared_access_policy_key
#   key_vault_id = module.key_vault.id
#   tags         = local.common_tags
#   depends_on   = [ module.iot_hub ]
# }

# # Current subscription context
# data "azurerm_client_config" "current" {}

# Storage Account
module "storage_account" {
  source              = "../../modules/storage_account"
  storage_account_name = "${local.sa_prefix}sa"
  resource_group_name  = module.resource_group.name
  location             = var.location
  tags                 = local.common_tags
  account_tier         = "Standard"
  account_replication_type = "LRS"
}

module "identity" {
  source = "../../modules/identity"

  name                = "${local.resource_prefix}-id"
  resource_group_name = module.resource_group.name
  location            = var.location

  depends_on = [ module.resource_group ]
}

module "stream_analytics" {
  source = "../../modules/stream_analytics"

  name                = "asa-${local.resource_prefix}"
  resource_group_name = module.resource_group.name
  location            = var.location

  identity_id         = module.identity.id
  #iot_hub_name        = module.iot_hub.name
  #shared_access_policy_key = module.key_vault.get_secret["IotHubSharedAccessPolicyKey"]
  storage_account_name = module.storage_account.storage_account_name
  storage_account_key  = module.storage_account.primary_access_key
  content_storage_policy = "JobStorageAccount"
  authentication_mode = "ConnectionString"
  transformation_query = <<-EOQ
  SELECT 
    IoTHub.ConnectionDeviceId AS deviceid,
    AVG(Temperature) AS avg_temp,
    AVG(Humidity) AS avg_humidity,
    System.Timestamp() AS window_end
  FROM
      [iotbreeze-dev-iot]
  TIMESTAMP BY EventEnqueuedUtcTime
  GROUP BY
      IoTHub.ConnectionDeviceId,
      TumblingWindow(minute, 5)
    EOQ
  tags = local.common_tags

  depends_on = [ module.iot_hub ]
}


# # PostgreSQL Flexible Server
module "postgres" {
  source = "../../modules/postgres"

  name                = "pg-${local.resource_prefix}"
  resource_group_name = module.resource_group.name
  location            = var.location

  database_name = var.postgres_database_name
  admin_username = var.postgres_admin_username
  admin_password = var.postgres_admin_password
  depends_on = [module.resource_group]
}
