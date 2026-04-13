resource "azurerm_resource_group" "day09_rg" {
  name = "RG-Day09-001"
  location = var.location
  tags = {
    environment = var.environment
    managed_by = var.resource_tags["managed_by"]
    owner      = var.resource_tags["owner"]
    department  = var.resource_tags["department"]
  }

  lifecycle {
    create_before_destroy = true
  }
}


resource "azurerm_storage_account" "storage_account" {
  for_each = var.storage_account_names
  name                     = each.key
  resource_group_name      = azurerm_resource_group.day09_rg.name
  location                 = azurerm_resource_group.day09_rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = var.environment
    managed_by = var.resource_tags["managed_by"]
    owner      = var.resource_tags["owner"]
    department  = var.resource_tags["department"]
  }
  lifecycle {
    create_before_destroy = true
  }
}