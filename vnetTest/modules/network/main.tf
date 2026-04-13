# networking/main.tf

resource "azurerm_virtual_network" "vnet" {
    name                = var.vnet_name
    location            = var.location
    resource_group_name = var.resource_group_name
    ip_address_pool {
        id = var.address_pool_id
        number_of_ip_addresses = var.number_of_ip_addresses
    }
    tags                = var.tags
}

resource "azurerm_subnet" "subnet" {
    for_each = var.subnets

    name                 = each.key
    resource_group_name  = var.resource_group_name
    virtual_network_name = azurerm_virtual_network.vnet.name
  ip_address_pool {
    id = var.address_pool_id
    number_of_ip_addresses = each.value.number_of_ip_addresses
  }
}