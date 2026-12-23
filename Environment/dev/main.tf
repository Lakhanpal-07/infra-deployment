module "resource_group" {
  source  = "../../Modules/azurerm_resource_group"
  rg_name = var.rg_names
}

module "vnet" {
  source = "../../Modules/azurerm_virtual_networks"
  vnets  = var.vnet_names

  depends_on = [module.resource_group]
}

module "subnet" {
  source  = "../../Modules/azurerm_subnets"
  subnets = var.subnet_names

  depends_on = [module.vnet]
}

module "public_ip" {
  source          = "../../Modules/azurerm_public-ip"
  public_ip_names = var.public_ip_names

  depends_on = [module.resource_group]
}

module "nsg" {
  source            = "../../Modules/azurerm_nsg"
  nsg_name          = var.nsg_names
  nsg_security_rule = var.nsg_security_rules

  depends_on = [module.resource_group]
}

module "nic" {
  source                    = "../../Modules/azurerm_nic"
  nic_names                 = var.nic_names
  nic_nsg_association_names = var.nic_nsg_association_names

  depends_on = [module.subnet, module.public_ip, module.nsg]
}

module "keyvault" {
  source         = "../../Modules/azurerm_keyvault"
  keyvault_names = var.keyvault_names
}

variable "virtual_linux_machine_names" {
  description = "Linux virtual machine names and configuration"
  type        = any
}

module "virtual_linux_machine" {
  source              = "../../Modules/azurerm_Linux_Virtual_Machine"
  linux_vm_name       = var.virtual_linux_machine_names
  nic_names           = var.nic_names
  keyvault_names      = var.keyvault_names
  key_vault_vm_access = var.key_vault_vm_access

  depends_on = [module.nic, module.keyvault]
}
