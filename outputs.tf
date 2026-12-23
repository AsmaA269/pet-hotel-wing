output "website_url" {
  value = azurerm_storage_account.pantry.primary_web_endpoint
}

output "guest_count" {
  value = length(var.guests)
}

output "resource_group" {
  value = azurerm_resource_group.wing.name
}