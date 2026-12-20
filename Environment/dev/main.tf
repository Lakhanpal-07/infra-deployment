module "resource_group" {
  source  = "../../Modules/azurerm_resource_group"
  rg_name = var.rg_names
}

module "vnet" {
  depends_on = [module.resource_group]
  source     = "../../Modules/azurerm_virtual_network"
  vnet_name  = var.vnet_names
}

module "subnet" {
  depends_on  = [module.vnet]
  source      = "../../Modules/azurerm_subnet"
  subnet_name = var.subnet_names
}

module "nic" {
  depends_on                = [module.subnet]
  source                    = "../../Modules/azurerm_nic"
  nic_names                 = var.nic_names
  nic_nsg_association_names = var.nic_nsg_association_names
}

module "public_ip" {
  depends_on      = [module.nic]
  source          = "../../Modules/azurerm_public_ip"
  public_ip_names = var.public_ip_names
}

module "nsg" {
  depends_on = [module.nic]
  source     = "../../Modules/azurerm_nsg"
  nsg_name   = var.nsg_names
  nsg_security_rule = var.nsg_security_rules
}

module "nsg_association" {
  depends_on = [module.nic, module.nsg]
  source     = "../../Modules/azurerm_nsg_association"
  nic_nsg_association_names = var.nic_nsg_association_names
}

module "virtual_linux_machine" {
  depends_on = [module.nic, module.public_ip]
  source     = "../../Modules/azurerm_virtual_linux_machine"
  virtual_linux_machine_names = var.virtual_linux_machine_names
}