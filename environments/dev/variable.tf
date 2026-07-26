variable "rg_details" {
  type = map(object({
    rgname   = string
    location = string
  }))
}

variable "vnet_details" {
  type = map(object({
    vnetname      = string
    location      = string
    rgname        = string
    address_space = list(string)
  }))
}


variable "subnet_details" {
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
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
}


variable "nsg_association" {
  type = map(object({
    subnet_id                 = string
    network_security_group_id = string
  }))

}
