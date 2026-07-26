output "id" {
  description = "The ID of the Virtual Machine."
  value       = azurerm_linux_virtual_machine.vm.id
}

output "name" {
  description = "The Name of the Virtual Machine."
  value       = azurerm_linux_virtual_machine.vm.name
}
