resource "azurerm_storage_account" "this" {
 
  name                =     var.storage_account_name # must be between 3 and 24 characters in length and may contain numbers and lowercase letters only
  location            =     var.location
  resource_group_name =     var.resource_group_name
  account_tier             = var.account_tier
  account_replication_type = var.account_replication_type

  tags = var.tags
}