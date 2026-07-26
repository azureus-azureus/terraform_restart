output "id" {
  description = "The ID of the SQL Database."
  value       = azurerm_mssql_database.db.id
}

output "name" {
  description = "The Name of the SQL Database."
  value       = azurerm_mssql_database.db.name
}
