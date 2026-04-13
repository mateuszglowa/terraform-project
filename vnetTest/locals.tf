locals {
  common_tags = merge(var.common_tags, {
    environment = var.environment
  })
}

output "common_tags" { value = local.common_tags }