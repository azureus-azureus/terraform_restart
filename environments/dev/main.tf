module "rgs" {
  source   = "../../modules/resource_group"
  for_each = var.rg_details

  name     = each.value.rgname
  location = each.value.location

}



module "vnet" {
  depends_on = [module.rgs]
  source     = "../../modules/virtual_network"
  for_each   = var.vnet_details

  name                = each.value.vnetname
  resource_group_name = each.value.rgname
  location            = each.value.location
  address_space       = each.value.address_space
}


module "subnet" {
  depends_on = [module.vnet]
  source     = "../../modules/subnet"
  for_each   = var.subnet_details

  name                 = each.value.name
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
  address_prefixes     = each.value.address_prefixes
}

module "nsg_group" {
  depends_on          = [module.rgs]
  source              = "../../modules/network_security_group"
  for_each            = var.nsg_details
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  security_rule       = each.value.security_rule

}

module "nsg_association" {
  source   = "../../modules/subnet_nsg_association"
  for_each = var.nsg_association

  subnet_id                 = module.subnet[each.value.subnet_key].id
  network_security_group_id = module.nsg_group[each.value.nsg_key].id

}
