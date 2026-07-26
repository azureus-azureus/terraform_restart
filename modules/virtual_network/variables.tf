variable "name" {
  type        = string
  description = "The name of the Virtual Network."
}

variable "location" {
  type        = string
  description = "The Azure region where the Virtual Network will be created (e.g. 'centralindia')."
}

variable "resource_group_name" {
  type        = string
  description = "The name of the Resource Group in which the Virtual Network will be created."
}

variable "address_space" {
  type        = list(string)
  description = "The list of address spaces used by the Virtual Network (e.g. ['10.10.0.0/16'])."
}