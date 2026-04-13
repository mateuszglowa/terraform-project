locals {
  common_tags = {
    owner      = "matglo"
    managed_by = "matglo"
    department = "startup"
    environment = var.environment
  }
}

locals {
  domain_name = data.azuread_domains.aad.domains.0.domain_name
  users = csvdecode(file("users.csv"))
}

output "common_tags" { value = local.common_tags }

output "usernames" {
  value = [for user in local.users : "${user.first_name} ${user.last_name}"]
}

output "domain" {
  value = local.domain_name
}
