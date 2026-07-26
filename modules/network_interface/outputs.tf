output "id" {
  description = "The ID of the Network Interface."
  value       = azurerm_network_interface.nic.id
}

output "name" {
  description = "The Name of the Network Interface."
  value       = azurerm_network_interface.nic.name
}
