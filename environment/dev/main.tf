module "resource_group" {
  source = "../../modules/resource_group"
  rgs    = var.rgs
}

module "virtual_network" {
  source     = "../../modules/virtual_network"
  vnets      = var.vnets
  depends_on = [module.resource_group]
}

module "subnet" {
  source     = "../../modules/subnet"
  subnets    = var.subnets
  depends_on = [module.virtual_network]
}

module "public_ip" {
  source     = "../../modules/public_ip"
  pips       = var.pips
  depends_on = [module.network_interface]
}

module "network_interface" {
  source     = "../../modules/network_interface"
  nics       = var.nics
  depends_on = [module.subnet]
  subnet_id  = module.subnet.subnet_id
}

module "network_security_group" {
  source = "../../modules/network_security_group"
  nsgs   = var.nsgs
}

module "subnet_network_security_group_associati" {
  source       = "../../modules/subnet_nsg_association"
  associations = var.associations
  subnet_id    = module.subnet.subnet_id
  nsg_id       = module.network_security_group.nsg_id
}

module "virtual_machine" {
  source = "../../modules/virtual_machine"
  vms    = var.vms
  nic_id = module.network_interface.nic_id
}