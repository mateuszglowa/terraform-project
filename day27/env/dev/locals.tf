locals {
  common_tags = {
    owner      = "matglo"
    managed_by = "matglo"
    department = "day27"
    environment = var.environment
  }
}

output "common_tags" { value = local.common_tags }