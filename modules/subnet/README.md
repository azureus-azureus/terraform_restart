# Module: subnet

Creates an Azure Subnet within an existing Virtual Network.

## Usage

```hcl
module "subnet" {
  source = "../../modules/subnet"

  name                 = "snet-web-azureus-cin-dev"
  resource_group_name  = "rg-azureus-cin-dev-01"
  virtual_network_name = "vnet-azureus-cin-dev-01"
  address_prefixes     = ["10.10.1.0/24"]
}
```

## Inputs

| Name | Type | Required | Description |
|------|------|----------|-------------|
| `name` | `string` | ✅ | The name of the Subnet |
| `resource_group_name` | `string` | ✅ | The Resource Group name |
| `virtual_network_name` | `string` | ✅ | The name of the parent VNet |
| `address_prefixes` | `list(string)` | ✅ | CIDR address prefix(es) for the Subnet |

## Outputs

| Name | Description |
|------|-------------|
| `id` | The ID of the Subnet |
| `name` | The name of the Subnet |
