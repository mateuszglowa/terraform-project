locals {
  nsg_rules = {
    "Allow-HTTP" = {
        access = "Allow"
        protocol = "Tcp"
        source_port_range = "*"
        source_address_prefix = "*"
        destination_address_prefix = "*"
        priority = 100
        destination_port_range = "80"
        description = "Allow HTTP"
    },
    "Allow HTTPS" = {
        priority = 200
        destination_port_range = "443"
        description = "Allow HTTPS"
        access = "Allow"
        protocol = "Tcp"
        source_port_range = "*"
        source_address_prefix = "*"
        destination_address_prefix = "*"
    }
  }



  merge_tags = merge(
    {
      environment = var.environment
    },
    var.resource_tags
  )
}