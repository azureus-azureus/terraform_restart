# Production Environment

This environment is a **placeholder** — infrastructure configuration is not yet defined.

## Planned
- Production-grade configuration with remote backend (Azure Blob Storage)
- Stricter NSG rules and Key Vault purge protection enabled
- Node counts and VM sizes tuned for production load

## To activate
1. Copy `environments/dev/*.tf` files here
2. Create a `terraform.tfvars` with production-specific values
3. Configure a remote backend:
   ```hcl
   backend "azurerm" {
     resource_group_name  = "rg-tfstate"
     storage_account_name = "satfstateazureus"
     container_name       = "tfstate"
     key                  = "prod/terraform.tfstate"
   }
   ```
4. Run `terraform init && terraform plan`

> ⚠️ **Never apply to prod without a reviewed `terraform plan` output.**
