# Module: aks

Creates an Azure Kubernetes Service (AKS) cluster with a system-assigned managed identity and a single default node pool deployed into a specified subnet.

## Usage

```hcl
module "aks" {
  source = "../../modules/aks"

  name                = "aks-azureus-cin-dev-01"
  location            = "centralindia"
  resource_group_name = "rg-azureus-cin-dev-01"
  dns_prefix          = "azureus-dev"
  node_count          = 2
  vm_size             = "Standard_DS2_v2"
  vnet_subnet_id      = module.subnet["subnet_aks"].id
}
```

## Inputs

| Name | Type | Default | Required | Description |
|------|------|---------|----------|-------------|
| `name` | `string` | — | ✅ | The name of the AKS cluster |
| `location` | `string` | — | ✅ | The Azure region |
| `resource_group_name` | `string` | — | ✅ | The Resource Group name |
| `dns_prefix` | `string` | — | ✅ | DNS prefix for the cluster FQDN |
| `node_count` | `number` | `1` | ❌ | Number of nodes in the default pool |
| `vm_size` | `string` | `Standard_DS2_v2` | ❌ | VM size for the default node pool |
| `vnet_subnet_id` | `string` | — | ✅ | Subnet ID to deploy node pool into |

## Outputs

| Name | Description |
|------|-------------|
| `id` | The ID of the AKS cluster |
| `name` | The name of the AKS cluster |
