output "id" {
  description = "The ID of the Public IP."
  value       = azurerm_public_ip.pip.id
}

output "name" {
  description = "The Name of the Public IP."
  value       = azurerm_public_ip.pip.name
}
