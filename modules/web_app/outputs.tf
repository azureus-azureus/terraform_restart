output "id" {
  description = "The ID of the Web App."
  value       = azurerm_linux_web_app.webapp.id
}

output "name" {
  description = "The Name of the Web App."
  value       = azurerm_linux_web_app.webapp.name
}
