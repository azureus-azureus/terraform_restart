# Module: resource_group

Creates an Azure Resource Group.

## Usage

```hcl
module "rg" {
  source = "../../modules/resource_group"

  name     = "rg-azureus-cin-dev-01"
  location = "centralindia"
}
```

## Inputs

| Name | Type | Required | Description |
|------|------|----------|-------------|
| `name` | `string` | ✅ | The name of the Resource Group |
| `location` | `string` | ✅ | The Azure region (e.g. `centralindia`) |

## Outputs

| Name | Description |
|------|-------------|
| `id` | The ID of the Resource Group |
| `name` | The name of the Resource Group |
