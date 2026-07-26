variable "rg_details" {
  type = map(object({
    rgname   = string
    location = string
  }))
  description = "A map of Resource Groups to create. Key is a unique identifier; value contains the RG name and Azure region."
}

variable "vnet_details" {
  type = map(object({
    vnetname      = string
    location      = string
    rgname        = string
    address_space = list(string)
  }))
  description = "A map of Virtual Networks to create. Key is a unique identifier; value contains VNet name, location, RG name, and address space."
}

variable "subnet_details" {
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
  description = "A map of Subnets to create. Key is a unique identifier; value contains subnet name, RG, VNet name, and address prefixes."
}

variable "nsg_details" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string

    security_rule = map(object({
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
  }))
  description = "A map of Network Security Groups to create, each with its own set of security rules."
}

variable "nsg_association" {
  type = map(object({
    subnet_key = string
    nsg_key    = string
  }))
  description = "A map of Subnet-to-NSG associations. Each value references a key from subnet_details and nsg_details."
}
