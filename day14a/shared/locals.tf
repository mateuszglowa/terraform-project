locals {
  common_tags = {
    owner      = "MG"
    managed_by = "terraform"
    department = "devops"
    environment = var.environment
  }
}

output "common_tags" { value = local.common_tags }