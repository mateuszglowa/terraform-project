
resource "azurerm_resource_group" "day06_rg" {
  name = "RG-Day06-001"
  location = var.location
  tags = local.common_tags
}


