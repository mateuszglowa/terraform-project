
module "resource_group" {
  source = "./modules/resource-group"

  name  = var.resource_group_name_pattern
  location = var.location
  tags     = local.common_tags
}

# use data to get the specifc Azure network manager IPAM pool 
data "azurerm_network_manager_ipam_pool" "this" {
  name                = "test-address-pool1"
  network_manager_id  = "/subscriptions/${var.subscription_id}/resourceGroups/rg-dev-shared/providers/Microsoft.Network/networkManagers/anm-dev-shared"
}

module "network" {
  source = "./modules/network"

  vnet_name          = var.vnet_name
  #vnet_address_space = var.vnet_address_space
  address_pool_id = data.azurerm_network_manager_ipam_pool.this.id
  number_of_ip_addresses = "8192"
  location           = var.location
  resource_group_name = module.resource_group.name
  tags                = local.common_tags

  subnets = var.subnets

  depends_on = [ data.azurerm_network_manager_ipam_pool.this ]
}

# module "peering" {
#   source = "./modules/peering"
#   count  = var.enable_peering ? 1 : 0

#   rg_name    = module.resource_group.name
#   vnet1_name = module.network.vnet_name
#   vnet1_id   = module.network.vnet_id
#   vnet2_name = var.remote_vnet_name
#   vnet2_id   = var.remote_vnet_id
# }