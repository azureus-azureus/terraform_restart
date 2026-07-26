rg_details = {
  rg1 = {
    rgname   = "rg-azureus-cin-dev-01"
    location = "centralindia"
  }
}

vnet_details = {
  vnet1 = {
    vnetname      = "vnet-azureus-cin-dev-01"
    rgname        = "rg-azureus-cin-dev-01"
    location      = "centralindia"
    address_space = ["10.10.0.0/16"]
  }
}

subnet_details = {
  subnet_web = {
    name                 = "snet-web-azureus-cin-dev"
    resource_group_name  = "rg-azureus-cin-dev-01"
    virtual_network_name = "vnet-azureus-cin-dev-01"
    address_prefixes     = ["10.10.1.0/24"]
  }
  subnet_app = {
    name                 = "snet-app-azureus-cin-dev"
    resource_group_name  = "rg-azureus-cin-dev-01"
    virtual_network_name = "vnet-azureus-cin-dev-01"
    address_prefixes     = ["10.10.2.0/24"]
  }
  subnet_db = {
    name                 = "snet-db-azureus-cin-dev"
    resource_group_name  = "rg-azureus-cin-dev-01"
    virtual_network_name = "vnet-azureus-cin-dev-01"
    address_prefixes     = ["10.10.3.0/24"]
  }
  subnet_aks = {
    name                 = "snet-aks-azureus-cin-dev"
    resource_group_name  = "rg-azureus-cin-dev-01"
    virtual_network_name = "vnet-azureus-cin-dev-01"
    address_prefixes     = ["10.10.4.0/24"]
  }
  subnet_hub = {
    name                 = "snet-hub-azureus-cin-dev"
    resource_group_name  = "rg-azureus-cin-dev-01"
    virtual_network_name = "vnet-azureus-cin-dev-01"
    address_prefixes     = ["10.10.5.0/24"]
  }
}

nsg_details = {
  nsg_web = {
    name                = "nsg-web-azureus-cin-dev"
    location            = "centralindia"
    resource_group_name = "rg-azureus-cin-dev-01"

    security_rule = {
      allow_http = {
        rule_name                  = "Allow_HTTP"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
      allow_https = {
        rule_name                  = "Allow_HTTPS"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "443"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    }
  }
  nsg_app = {
    name                = "nsg-app-azureus-cin-dev"
    location            = "centralindia"
    resource_group_name = "rg-azureus-cin-dev-01"

    security_rule = {
      allow_app = {
        rule_name                  = "Allow_App_Port"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "8080"
        source_address_prefix      = "10.10.1.0/24"
        destination_address_prefix = "*"
      }
    }
  }
  nsg_db = {
    name                = "nsg-db-azureus-cin-dev"
    location            = "centralindia"
    resource_group_name = "rg-azureus-cin-dev-01"

    security_rule = {
      allow_sql = {
        rule_name                  = "Allow_SQL_Port"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "1433"
        source_address_prefix      = "10.10.2.0/24"
        destination_address_prefix = "*"
      }
    }
  }
  nsg_aks = {
    name                = "nsg-aks-azureus-cin-dev"
    location            = "centralindia"
    resource_group_name = "rg-azureus-cin-dev-01"

    security_rule = {}
  }
  nsg_hub = {
    name                = "nsg-hub-azureus-cin-dev"
    location            = "centralindia"
    resource_group_name = "rg-azureus-cin-dev-01"

    security_rule = {}
  }
}

nsg_association = {
  assoc_web = {
    subnet_key = "subnet_web"
    nsg_key    = "nsg_web"
  }
  assoc_app = {
    subnet_key = "subnet_app"
    nsg_key    = "nsg_app"
  }
  assoc_db = {
    subnet_key = "subnet_db"
    nsg_key    = "nsg_db"
  }
  assoc_aks = {
    subnet_key = "subnet_aks"
    nsg_key    = "nsg_aks"
  }
  assoc_hub = {
    subnet_key = "subnet_hub"
    nsg_key    = "nsg_hub"
  }
}
