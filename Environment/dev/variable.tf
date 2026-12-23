variable "rg_names" {
  type = map(object({
    name     = string
    location = string
  }))
}

variable "vnet_names" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
}
variable "subnet_names" {
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
}

variable "nic_names" {
  type = map(object({
    name                          = string
    location                      = string
    resource_group_name           = string
    ip_configuration_name         = string
    subnet_id                     = string
    private_ip_address_allocation = string
    public_ip_address_id          = string
  }))
}
variable "nic_nsg_association_names" {
  type = map(object({
    network_interface_id      = string
    network_security_group_id = string
  }))
}
variable "public_ip_names" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    allocation_method   = string
    sku                 = string
  }))
}

variable "nsg_names" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
  }))
}

variable "nsg_security_rules" {
  type = map(object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))
}

variable "keyvault_names" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    tenant_id           = string
    sku_name            = string
  }))
  default = {}
}

variable "key_vault_vm_access" {

  type = map(object({
    key_vault_key = string
    vm_key        = string
  }))
  default = {}
}

variable "virtual_linux_machine_names" {
  description = "Linux virtual machine names and configuration"
  type = map(object({
    name                            = string
    location                        = string
    resource_group_name             = string
    vm_size                         = string
    admin_username                  = string
    key_vault_key                   = string
    disable_password_authentication = bool
    image_publisher                 = string
    image_offer                     = string
    image_sku                       = string
    image_version                   = string
    cache                           = string
    storage_account_type            = string
    secret_name                     = string
    password_length                 = number
  }))
}


