variable "name" {
  type        = string
  description = "The name of the Network Security Group."
}

variable "location" {
  type        = string
  description = "The Azure region where the NSG will be created (e.g. 'centralindia')."
}

variable "resource_group_name" {
  type        = string
  description = "The name of the Resource Group in which the NSG will be created."
}

variable "security_rule" {
  type = map(object({
    rule_name                  = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))
  description = "A map of security rules to associate with the NSG. Each key is a unique rule identifier."
}