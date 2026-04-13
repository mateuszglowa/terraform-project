
module "resource_group" {
  source = "../../../day15/modules/resource-group"

  name  = var.rg_name
  location = var.location
  tags     = local.common_tags
}

module "vnet" {
  source = "../../../day15/modules/network"

  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  vnet_name           = "vnet-${var.environment}"
  vnet_address_space  = ["10.0.0.0/16"]
  subnets = {
      subnet1 = {
          name             = "subnet-dev"
          address_prefixes = ["10.0.1.0/24"]
      }
      subnet2 = {
          name             = "subnet-dev-2"
          address_prefixes = ["10.0.2.0/24"]
      }
  }
}

module "vnet2" {
  source = "../../../day15/modules/network"

  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  vnet_name           = "vnet-2-${var.environment}"
  vnet_address_space  = ["10.1.0.0/16"]
  subnets = {
      subnet1 = {
          name             = "subnet-dev"
          address_prefixes = ["10.1.1.0/24"]
      }
      subnet2 = {
          name             = "subnet-dev-2"
          address_prefixes = ["10.1.2.0/24"]
      }
  }
}

module "vnet_peering" {
  source     = "../../../day15/modules/peering"
  rg_name    = module.resource_group.name
  vnet1_name = module.vnet.vnet_name
  vnet1_id   = module.vnet.vnet_id
  vnet2_name = module.vnet2.vnet_name
  vnet2_id   = module.vnet2.vnet_id
}