# Test Environment

This environment is a **placeholder** — infrastructure configuration is not yet defined.

## Planned
- Mirror of `dev` environment for integration and regression testing
- Remote backend will be configured before activation

## To activate
1. Copy `environments/dev/*.tf` files here
2. Create a `terraform.tfvars` with test-specific values
3. Configure a remote backend
4. Run `terraform init && terraform plan`
