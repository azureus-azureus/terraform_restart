# Module: network_security_group

Creates an Azure Network Security Group (NSG) and its associated security rules as separate `azurerm_network_security_rule` resources.

> **Note**: Rules are managed as individual resources (not inline blocks) to allow independent lifecycle management.

## Usage

```hcl
module "nsg_web" {
  source = "../../modules/network_security_group"

  name                = "nsg-web-azureus-cin-dev"
  location            = "centralindia"
  resource_group_name = "rg-azureus-cin-dev-01"

  security_rule = {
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
```

## Inputs

| Name | Type | Required | Description |
|------|------|----------|-------------|
| `name` | `string` | ✅ | The name of the NSG |
| `location` | `string` | ✅ | The Azure region |
| `resource_group_name` | `string` | ✅ | The Resource Group name |
| `security_rule` | `map(object({...}))` | ✅ | Map of security rules. Pass an empty map `{}` for no rules. |

## Outputs

| Name | Description |
|------|-------------|
| `id` | The ID of the NSG |
| `name` | The name of the NSG |
