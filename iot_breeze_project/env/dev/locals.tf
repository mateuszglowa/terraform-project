locals {
  resource_prefix = "${var.project_name}-${var.environment}"
  sa_prefix = "${var.project_name}${var.environment}"
  common_tags = {
    environment = var.environment
    managed_by  = "terraform"
    project     = "iot-breeze"
  }
}


output "common_tags" { value = local.common_tags }