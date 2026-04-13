
module "resource_group" {
  source = "../../../day17/modules/resource-group"

  name  = var.resource_group_name
  location = var.location
  tags     = local.common_tags
}

module "ServicePrincipal" {
  source = "../../../day20/modules/service-principal"
  service_principal_name = var.service_principal_name
}


module "keyvault" {
  source = "../../../day20/modules/key-vault"

  name                = var.key_vault_name
  resource_group_name = module.resource_group.name
  location            = var.location
  tags                = local.common_tags
}

resource "azurerm_key_vault_secret" "client_id" {
  name         = "${module.ServicePrincipal.service_principal_name}-client-id"
  value        = module.ServicePrincipal.client_id
  key_vault_id = module.keyvault.id

  depends_on = [
    module.keyvault
  ]
}

resource "azurerm_key_vault_secret" "client_secret" {
  name         = "${module.ServicePrincipal.service_principal_name}-client-secret"
  value        = module.ServicePrincipal.client_secret
  key_vault_id = module.keyvault.id

  depends_on = [
    module.keyvault
  ]
}

module "ssh_key" {
  source = "../../../day20/modules/ssh-key"

  key_vault_id = module.keyvault.id

  depends_on = [
    module.keyvault
  ]
}

#create Azure Kubernetes Service
module "aks" {
  source                 = "../../../day20/modules/aks"
  client_id              = module.ServicePrincipal.client_id
  client_secret          = module.ServicePrincipal.client_secret
  aks_cluster_name       = var.aks_cluster_name
  location               = var.location
  resource_group_name    = module.resource_group.name
  ssh_public_key         = module.ssh_key.public_key
  tags                   = local.common_tags
  oidc_issuer_enabled    = true
  kubernetes_version     = var.aks_version
  depends_on = [
    module.ServicePrincipal,
    module.ssh_key
  ]
}

resource "local_file" "kubeconfig" {
  depends_on   = [module.aks]
  filename     = "./kubeconfig"
  content      = module.aks.config
  
}