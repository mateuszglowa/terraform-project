resource "azurerm_resource_group" "day10_rg" {
  name = "RG-Day10-001"
  location = var.location
  tags = local.merge_tags

  lifecycle {
    create_before_destroy = true
  }
}


resource "azurerm_network_security_group" "nsg" {
  name                = "acceptanceTestSecurityGroup1"
  location            = azurerm_resource_group.day10_rg.location
  resource_group_name = azurerm_resource_group.day10_rg.name

  dynamic "security_rule" {
    for_each = local.nsg_rules
    content {
      name                       = security_rule.key
      priority                   = security_rule.value.priority
      direction                  = "Inbound"
      access                     = security_rule.value.access
      protocol                   = security_rule.value.protocol
      source_port_range          = security_rule.value.source_port_range
      destination_port_range     = security_rule.value.destination_port_range
      source_address_prefix      = security_rule.value.source_address_prefix
      destination_address_prefix = security_rule.value.destination_address_prefix
    }

    
  
  }

  # security_rule {
  #   name                       = "test123"
  #   priority                   = 100
  #   direction                  = "Inbound"
  #   access                     = "Allow"
  #   protocol                   = "Tcp"
  #   source_port_range          = "*"
  #   destination_port_range     = "*"
  #   source_address_prefix      = "*"
  #   destination_address_prefix = "*"
  # }

  tags = {
    environment = var.environment
  }
}

output "nsg" {
  description = "The ID of the Network Security Group"
  value = local.nsg_rules[*].Allow-HTTP #splat expression
  #value       = [for nsg in local.nsg_rules : nsg.description]
  #azurerm_network_security_group.nsg.id
}