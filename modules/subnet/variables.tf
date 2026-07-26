variable "name" {
  type        = string
  description = "The name of the Subnet."
}

variable "resource_group_name" {
  type        = string
  description = "The name of the Resource Group in which the Subnet will be created."
}

variable "virtual_network_name" {
  type        = string
  description = "The name of the Virtual Network to which this Subnet belongs."
}

variable "address_prefixes" {
  type        = list(string)
  description = "The list of address prefixes for the Subnet (e.g. ['10.10.1.0/24'])."
}