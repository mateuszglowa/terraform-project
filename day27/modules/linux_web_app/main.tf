resource "azurerm_service_plan" "this" {
  count               = var.service_plan_id == "" ? 1 : 0
  name                = var.plan_name
  resource_group_name = var.resource_group_name
  location            = var.location
  os_type             = "Linux"
  sku_name            = var.sku_name
}

locals {
  service_plan_id = var.service_plan_id != "" ? var.service_plan_id : try(azurerm_service_plan.this[0].id, "")
}

resource "azurerm_linux_web_app" "this" {
  name                = "${var.name}-webapp"
  resource_group_name = var.resource_group_name
  location            = var.location
  service_plan_id     = local.service_plan_id
  public_network_access_enabled = var.public_network_access_enabled

  identity {
    type = var.identity_type
  }

  site_config {
    always_on                                     = var.always_on
    container_registry_use_managed_identity       = false
    default_documents                             = ["Default.htm", "Default.html", "Default.asp", "index.htm", "index.html", "iisstart.htm", "default.aspx", "index.php", "hostingstart.html"]
    ftps_state                                    = "FtpsOnly"
    //health_check_eviction_time_in_min             = 0
    http2_enabled                                 = false
    load_balancing_mode                           = "LeastRequests"
    local_mysql_enabled                           = false
    managed_pipeline_mode                         = "Integrated"
    minimum_tls_version                           = "1.2"
    remote_debugging_enabled                      = false
    scm_minimum_tls_version                       = "1.2"
    scm_use_main_ip_restriction                   = false
    vnet_route_all_enabled                        = false
    websockets_enabled                            = false
    worker_count                                  = 1

    dynamic "application_stack" {
      for_each = [var.application_stack]
      content {
        node_version   = lookup(application_stack.value, "node_version", null)
        python_version = lookup(application_stack.value, "python_version", null)
      }
    }
  }

  app_settings = var.app_settings
}

resource "azurerm_linux_web_app_slot" "staging" {
  name                = "${var.name}-staging"
  app_service_id = azurerm_linux_web_app.this.id

  site_config {
    dynamic "application_stack" {
      for_each = [var.application_stack]
      content {
        node_version   = lookup(application_stack.value, "node_version", null)
        python_version = lookup(application_stack.value, "python_version", null)
      }
    }
  }

  app_settings = var.app_settings
}