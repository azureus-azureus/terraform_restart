output "id" {
  description = "The ID of the SQL Server."
  value       = azurerm_mssql_server.sql.id
}

output "name" {
  description = "The Name of the SQL Server."
  value       = azurerm_mssql_server.sql.name
}
