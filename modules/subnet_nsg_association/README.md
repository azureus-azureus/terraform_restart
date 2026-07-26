# Module: subnet_nsg_association

Associates an existing Azure Subnet with an existing Network Security Group.

## Usage

```hcl
module "nsg_assoc_web" {
  source = "../../modules/subnet_nsg_association"

  subnet_id                 = module.subnet["subnet_web"].id
  network_security_group_id = module.nsg_group["nsg_web"].id
}
```

## Inputs

| Name | Type | Required | Description |
|------|------|----------|-------------|
| `subnet_id` | `string` | ✅ | The resource ID of the Subnet to associate |
| `network_security_group_id` | `string` | ✅ | The resource ID of the NSG to attach |

## Outputs

| Name | Description |
|------|-------------|
| `id` | The ID of the Subnet–NSG association resource |
