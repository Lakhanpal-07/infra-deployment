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

variable "virtual_linux_machine_names" {
  type = map(object({
    name                 = string
    location             = string
    resource_group_name  = string
    network_interface_id = string
    size                 = string
    admin_username       = string
    admin_password       = string
    publisher            = string
    offer                = string
    sku                  = string
    version              = string
  }))
}
