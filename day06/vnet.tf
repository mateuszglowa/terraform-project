
resource "azurerm_network_security_group" "day06_nsg" {
  name                = "day06-nsg"
  location            = azurerm_resource_group.day06_rg.location
  resource_group_name = azurerm_resource_group.day06_rg.name
  tags = {
    environment = var.environment
    managed_by = var.resource_tags["managed_by"]
    owner      = var.resource_tags["owner"]
    department  = var.resource_tags["department"]
    }
}

resource "azurerm_virtual_network" "day06_vnet" {
  name                = "day06-vnet"
  location            = azurerm_resource_group.day06_rg.location
  resource_group_name = azurerm_resource_group.day06_rg.name
  address_space       = [element(var.network_config, 0)]
  dns_servers         = ["10.0.0.4", "10.0.0.5"]

  subnet {
    name             = "subnet1"
    address_prefixes = ["${element(var.network_config, 1)}/${element(var.network_config, 3)}"]
  }

  subnet {
    name             = "subnet2"
    address_prefixes = ["${element(var.network_config, 2)}/${element(var.network_config, 3)}"]
    security_group   = azurerm_network_security_group.day06_nsg.id
  }

  tags = { 
    environment = var.environment
    managed_by = var.resource_tags["managed_by"]
    owner      = var.resource_tags["owner"]
    department  = var.resource_tags["department"]
    }
}