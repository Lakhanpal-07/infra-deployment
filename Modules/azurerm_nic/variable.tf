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
