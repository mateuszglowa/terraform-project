resource "azurerm_stream_analytics_job" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location
  compatibility_level = var.compatibility_level
  data_locale         = var.data_locale
  events_late_arrival_max_delay_in_seconds = var.events_late_arrival_max_delay_in_seconds
  events_out_of_order_max_delay_in_seconds = var.events_out_of_order_max_delay_in_seconds
  events_out_of_order_policy               = var.events_out_of_order_policy
  output_error_policy                      = var.output_error_policy
  streaming_units                          = var.streaming_units
  sku_name                                 = var.sku_name
  tags                                     = var.tags
  transformation_query                     = var.transformation_query
  content_storage_policy                   = var.content_storage_policy

  job_storage_account {
    authentication_mode = var.authentication_mode
    account_name        = var.storage_account_name
    account_key         = var.storage_account_key
  }

  identity {
    type = "UserAssigned"
    identity_ids = [var.identity_id]
  }
}