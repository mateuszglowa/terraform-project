resource "azurerm_cognitive_account" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  kind                = var.kind
  sku_name            = var.sku_name

  dynamic "network_acls" {
    for_each = length(var.subnet_ids) > 0 ? [var.subnet_ids] : []
    content {
      default_action = "Deny"

      dynamic "virtual_network_rules" {
        for_each = var.subnet_ids
        content {
          subnet_id = virtual_network_rules.value
        }
      }
    }
  }

  tags = var.tags
}
