# ---------------------------------------------------------------------------
# Common locals for the DEV environment.
# Use these values when referencing shared identifiers within this environment
# to avoid hard-coding them in multiple places.
# ---------------------------------------------------------------------------
locals {
  environment = "dev"
  location    = "centralindia"
  rg_name     = "rg-azureus-cin-dev-01"
  vnet_name   = "vnet-azureus-cin-dev-01"

  # Common tags applied to all resources in this environment.
  common_tags = {
    Environment = local.environment
    ManagedBy   = "Terraform"
    Project     = "azureus"
  }
}
