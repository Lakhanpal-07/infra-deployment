resource "azurerm_network_interface" "nic" {
  for_each            = var.nic_names
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = each.value.ip_configuration_name
    subnet_id                     = each.value.subnet_id
    private_ip_address_allocation = each.value.private_ip_address_allocation
    public_ip_address_id          = each.value.public_ip_address_id
  }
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

resource "azurerm_network_interface_security_group_association" "nic_nsg_association" {
  for_each                  = var.nic_nsg_association_names
  network_interface_id      = each.value.network_interface_id
  network_security_group_id = each.value.network_security_group_id

  depends_on = [azurerm_network_interface.nic]
}

variable "nic_nsg_association_names" {
  type = map(object({
    network_interface_id      = string
    network_security_group_id = string
  }))
}
