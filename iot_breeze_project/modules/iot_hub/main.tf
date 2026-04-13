resource "azurerm_iothub" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location

  sku {
    name     = var.sku
    capacity = var.capacity
  }

  event_hub_partition_count     = var.event_hub_partition_count
  event_hub_retention_in_days   = var.event_hub_retention_in_days
  min_tls_version               = "1.2"
  public_network_access_enabled = true

  tags = var.tags

}

data "azurerm_iothub_shared_access_policy" "this" {
  name                = "iothubowner"
  resource_group_name = var.resource_group_name
  iothub_name         = azurerm_iothub.this.name

}