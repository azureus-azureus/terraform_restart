# Terraform Azure Infrastructure — Terraform_Restart

This repository contains reusable Terraform modules for deploying Azure infrastructure, organized by environment.

## Repository Structure

```
.
├── environments/
│   ├── dev/     # Development environment — active
│   ├── test/    # Test environment — placeholder
│   └── prod/    # Production environment — placeholder
└── modules/
    ├── resource_group/
    ├── virtual_network/
    ├── subnet/
    ├── network_security_group/
    ├── subnet_nsg_association/
    ├── aks/
    ├── key_vault/
    └── ...      # Additional modules (planned)
```

## Environments

| Environment | Status   | Backend   |
|-------------|----------|-----------|
| dev         | Active   | Local     |
| test        | Planned  | —         |
| prod        | Planned  | —         |

## Prerequisites

- [Terraform](https://www.terraform.io/downloads) >= 1.5.0
- [Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli) authenticated (`az login`)
- Azure subscription with Contributor access

## Usage

```bash
# Navigate to the target environment
cd environments/dev

# Initialise providers and backend
terraform init

# Review the execution plan
terraform plan

# Apply changes
terraform apply
```

## Naming Convention

Resources follow the pattern: `<type>-<project>-<region-abbr>-<env>-<index>`

Example: `rg-azureus-cin-dev-01`, `vnet-azureus-cin-dev-01`

## Modules

Each module under `modules/` has its own `README.md` with input/output documentation.
