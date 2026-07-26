variable "name" {
  type        = string
  description = "The name of the AKS (Kubernetes) cluster."
}

variable "location" {
  type        = string
  description = "The Azure region where the AKS cluster will be created (e.g. 'centralindia')."
}

variable "resource_group_name" {
  type        = string
  description = "The name of the Resource Group in which the AKS cluster will be created."
}

variable "dns_prefix" {
  type        = string
  description = "The DNS prefix for the AKS cluster. Used as the base for the fully qualified domain name."
}

variable "node_count" {
  type        = number
  default     = 1
  description = "The number of nodes in the default node pool."
}

variable "vm_size" {
  type        = string
  default     = "Standard_DS2_v2"
  description = "The VM size for the nodes in the default node pool (e.g. 'Standard_DS2_v2')."
}

variable "vnet_subnet_id" {
  type        = string
  description = "The ID of the Subnet in which the AKS default node pool will be provisioned."
}
