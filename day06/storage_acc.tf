resource "azurerm_storage_account" "day06_storage_account" {
  name                     = "staday06terraformdemomgx"  # must be between 3 and 24 characters in length and may contain numbers and lowercase letters only
  resource_group_name      = azurerm_resource_group.day06_rg.name
  location                 = azurerm_resource_group.day06_rg.location # implicit dependency
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags = local.common_tags

depends_on = [ azurerm_resource_group.day06_rg ]
}