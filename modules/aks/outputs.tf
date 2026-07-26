output "id" {
  description = "The ID of the AKS Cluster."
  value       = azurerm_kubernetes_cluster.aks.id
}

output "name" {
  description = "The Name of the AKS Cluster."
  value       = azurerm_kubernetes_cluster.aks.name
}
