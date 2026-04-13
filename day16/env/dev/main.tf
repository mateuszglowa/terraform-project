
data "azuread_domains" "aad" {
  only_initial = true
}

module "resource_group" {
  source = "../../../day16/modules/resource-group"

  name  = var.rg_name
  location = var.location
  tags     = local.common_tags
}

resource "azuread_user" "users" {
  for_each = { for user in local.users : "${user.first_name} ${user.last_name}" => user }

  user_principal_name = "${substr(each.value.first_name,0,1)}${lower(each.value.last_name)}@${local.domain_name}"
  display_name = "${each.value.first_name} ${each.value.last_name}"
  force_password_change = true
  department = each.value.department
  job_title = each.value.job_title
  
  password = format("%s%s%s!",
  lower(each.value.last_name),
  substr(lower(each.value.first_name),0,1),
  length(each.value.first_name)
  )
}


