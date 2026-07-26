output "id" {
  description = "The ID of the Private Endpoint."
  value       = azurerm_private_endpoint.pe.id
}

output "name" {
  description = "The Name of the Private Endpoint."
  value       = azurerm_private_endpoint.pe.name
}
