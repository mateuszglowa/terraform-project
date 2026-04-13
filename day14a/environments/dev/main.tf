resource "random_pet" "lb_hostname" {
}

resource "azurerm_resource_group" "rg" {
  name = "RG-Day14-001"
  location = var.location
  tags = local.common_tags

  lifecycle {
    create_before_destroy = true
  }
}

module "vnet" {
  source = "../../modules/networking"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  vnet_name           = "AppSpokeVnet"
  vnet_address_space  = ["10.0.0.0/16"]
  subnets = {
      subnet1 = {
          name             = "subnet1"
          address_prefixes = ["10.0.1.0/24"]
      }
      subnet2 = {
          name             = "subnet2"
          address_prefixes = ["10.0.2.0/24"]
      }
  }
}