output "id" {
  description = "The ID of the Application Gateway."
  value       = azurerm_application_gateway.appgw.id
}

output "name" {
  description = "The Name of the Application Gateway."
  value       = azurerm_application_gateway.appgw.name
}
