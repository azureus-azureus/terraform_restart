# Module: virtual_network

Creates an Azure Virtual Network (VNet).

## Usage

```hcl
module "vnet" {
  source = "../../modules/virtual_network"

  name                = "vnet-azureus-cin-dev-01"
  location            = "centralindia"
  resource_group_name = "rg-azureus-cin-dev-01"
  address_space       = ["10.10.0.0/16"]
}
```

## Inputs

| Name | Type | Required | Description |
|------|------|----------|-------------|
| `name` | `string` | ✅ | The name of the Virtual Network |
| `location` | `string` | ✅ | The Azure region |
| `resource_group_name` | `string` | ✅ | The Resource Group name |
| `address_space` | `list(string)` | ✅ | Address space(s) for the VNet |

## Outputs

| Name | Description |
|------|-------------|
| `id` | The ID of the Virtual Network |
| `name` | The name of the Virtual Network |
