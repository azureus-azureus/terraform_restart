variable "name" {
  type        = string
  description = "The name of the Azure Key Vault. Must be globally unique and 3–24 characters."
}

variable "location" {
  type        = string
  description = "The Azure region where the Key Vault will be created (e.g. 'centralindia')."
}

variable "resource_group_name" {
  type        = string
  description = "The name of the Resource Group in which the Key Vault will be created."
}

variable "sku_name" {
  type        = string
  default     = "standard"
  description = "The SKU tier for the Key Vault. Valid values are 'standard' or 'premium'."
}
