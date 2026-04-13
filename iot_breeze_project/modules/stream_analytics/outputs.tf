output "id" {
  value = azurerm_stream_analytics_job.this.id
}

output "name" {
  value = azurerm_stream_analytics_job.this.name
}

output "streaming_units" {
  value = azurerm_stream_analytics_job.this.streaming_units
}

output "transformation_query" {
  value = azurerm_stream_analytics_job.this.transformation_query
}