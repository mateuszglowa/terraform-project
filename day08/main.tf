
resource "azurerm_resource_group" "day08_rg" {
  name = "RG-Day08-001"
  location = var.location
  tags = {
    environment = var.environment
    managed_by = var.resource_tags["managed_by"]
    owner      = var.resource_tags["owner"]
    department  = var.resource_tags["department"]
  }
}

resource "random_integer" "suffix" {
  min = 10000
  max = 99999
}

resource "azurerm_storage_account" "day08_storage_account" {
  #count = 2
  for_each = var.storage_account_names
  #name                     = "${var.storage_account_name_prefix}${count.index}"
  name = each.value
  resource_group_name      = azurerm_resource_group.day08_rg.name
  location                 = azurerm_resource_group.day08_rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = {
    environment = var.environment
    managed_by = var.resource_tags["managed_by"]
    owner      = var.resource_tags["owner"]
    department  = var.resource_tags["department"]
  }
}