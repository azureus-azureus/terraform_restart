# Module: key_vault

Creates an Azure Key Vault with a system-assigned tenant ID and configurable SKU. Soft-delete is enabled by default (Azure requirement). Purge protection is left configurable.

## Usage

```hcl
module "kv" {
  source = "../../modules/key_vault"

  name                = "kv-azureus-cin-dev-01"
  location            = "centralindia"
  resource_group_name = "rg-azureus-cin-dev-01"
  sku_name            = "standard"
}
```

## Inputs

| Name | Type | Default | Required | Description |
|------|------|---------|----------|-------------|
| `name` | `string` | — | ✅ | Name of the Key Vault (must be globally unique, 3–24 chars) |
| `location` | `string` | — | ✅ | The Azure region |
| `resource_group_name` | `string` | — | ✅ | The Resource Group name |
| `sku_name` | `string` | `standard` | ❌ | SKU tier: `standard` or `premium` |

## Outputs

| Name | Description |
|------|-------------|
| `id` | The ID of the Key Vault |
| `name` | The name of the Key Vault |
