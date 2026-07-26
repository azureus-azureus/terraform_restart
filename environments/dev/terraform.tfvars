rg_details = {
  rg1 = {
    rgname   = "azureusrg1"
    location = "centralindia"
  }
  rg2 = {
    rgname   = "azureusrg2"
    location = "centralindia"
  }
}


vnet_details = {
  vnet1 = {
    vnetname      = "azureusvnet1"
    rgname        = "azureusrg1"
    location      = "centralindia"
    address_space = ["10.10.0.0/16"]
  }
  vnet2 = {
    vnetname      = "azureusvnet2"
    rgname        = "azureusrg2"
    location      = "centralindia"
    address_space = ["10.20.0.0/16"]
  }
}

subnet_details = {
  subnet1 = {
    name                 = "azureus-subnet1"
    resource_group_name  = "azureusrg1"
    virtual_network_name = "azureusvnet1"
    address_prefixes     = ["10.10.0.0/24"]
  }
  subnet2 = {
    name                 = "azureus-subnet2"
    resource_group_name  = "azureusrg2"
    virtual_network_name = "azureusvnet2"
    address_prefixes     = ["10.20.0.0/24"]
  }
}

nsg_details = {
  "nsg1" = {
    name                = "vm1_nsg"
    location            = "centralindia"
    resource_group_name = "azureusrg1"

    security_rule = {
      rule1 = {
        rule_name                  = "Allow_RDP"
        priority                   = 101
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "3389"
        source_address_prefix      = "*"
        destination_address_prefix = "*"

      }
      rule2 = {
        rule_name                  = "Allow_ICMP"
        priority                   = 102
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Icmp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"

      }
    }

  }
  "nsg2" = {
    name                = "vm2_nsg"
    location            = "centralindia"
    resource_group_name = "azureusrg2"

    security_rule = {
      rule1 = {
        rule_name                  = "Allow_SSH"
        priority                   = 101
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"

      }
      rule2 = {
        rule_name                  = "Allow_ICMP"
        priority                   = 102
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Icmp"
        source_port_range          = "*"
        destination_port_range     = "*"
        source_address_prefix      = "*"
        destination_address_prefix = "*"

      }
    }

  }
}


nsg_association = {
  assoc1 = {
    subnet_key = "subnet1"
    nsg_key    = "nsg1"
  }
}
