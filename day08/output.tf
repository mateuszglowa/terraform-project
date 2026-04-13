output "resource_group_name" {
  description = "The name of the Resource Group"
  value       = azurerm_resource_group.day08_rg.name
}

output "storage_account_names" {
  description = "The names of the Storage Accounts"
  value       = [for sa in azurerm_storage_account.day08_storage_account : sa.name]
}