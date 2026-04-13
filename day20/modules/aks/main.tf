# Datasource to get Latest Azure AKS latest Version
# Check if there is a var with the version name , if not , use the 
# latest version, if there is a var, use that version
# make sure the version specified in var is valid

data "azurerm_kubernetes_service_versions" "current" {
  location = var.location
  include_preview = false  
}
 
resource "azurerm_kubernetes_cluster" "aks-cluster" {
  name                  = var.aks_cluster_name
  location              = var.location
  resource_group_name   = var.resource_group_name
  dns_prefix            = "${var.resource_group_name}-cluster"           
  kubernetes_version    = "${var.kubernetes_version != "" ? var.kubernetes_version : data.azurerm_kubernetes_service_versions.current.latest_version}"
  node_resource_group   = "${var.resource_group_name}-nrg"
  oidc_issuer_enabled   = var.oidc_issuer_enabled
  
  default_node_pool {
    name       = "defaultpool"
    vm_size    = "Standard_D2s_v5"
    zones   = length(var.node_pool_zones) > 0 ? var.node_pool_zones : null
    auto_scaling_enabled = true
    max_count            = 3
    min_count            = 1
    os_disk_size_gb      = 30
    type                 = "VirtualMachineScaleSets"
    node_labels = {
      "nodepool-type"    = "system"
      "environment"      = "prod"
      "nodepoolos"       = "linux"
     } 
   tags = {
      "nodepool-type"    = "system"
      "environment"      = "prod"
      "nodepoolos"       = "linux"
   }

   upgrade_settings {
     max_surge                     = var.node_pool_max_surge
     drain_timeout_in_minutes      = 0
     node_soak_duration_in_minutes = 0
   }
  }

  service_principal  {
    client_id = var.client_id
    client_secret = var.client_secret
  }

  linux_profile {
    admin_username = "ubuntu"
    ssh_key {
        key_data = var.ssh_public_key
    }
  }

  network_profile {
      network_plugin = "azure"
      load_balancer_sku = "standard"
  }

  lifecycle {
    ignore_changes = [
      linux_profile[0].ssh_key[0].key_data,
    ]
  }

    
  }

