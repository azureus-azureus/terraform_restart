variable "name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "size" {
  type    = string
  default = "Standard_B1s"
}

variable "admin_username" {
  type    = string
  default = "adminuser"
}

variable "admin_ssh_public_key" {
  type = string
}

variable "network_interface_id" {
  type = string
}
