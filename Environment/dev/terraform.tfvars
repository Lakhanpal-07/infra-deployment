rg_names = {
  "rg1" = {
    name     = "rg1"
    location = "East US"
  }
}

vnet_names = {
  "vnet1" = {
    name                = "vnet1"
    location            = "East US"
    resource_group_name = "rg1"
    address_space       = ["10.143.0.0/16"]
  }
}

subnet_names = {
  "subnet1" = {
    name                 = "subnet1"
    resource_group_name  = "rg1"
    virtual_network_name = "vnet1"
    address_prefixes     = ["10.143.1.0/22"]
  }
}

nic_names = {
  "nic1" = {
    name                          = "nic1"
    location                      = "East US"
    resource_group_name           = "rg1"
    ip_configuration_name         = "ipconfig1"
    subnet_id                     = "/subscriptions/fbeab43d-0bf1-4eb0-9adf-3c307a02d598/resourceGroups/rg1/providers/Microsoft.Network/virtualNetworks/vnet1/subnets/subnet1"
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = "/subscriptions/fbeab43d-0bf1-4eb0-9adf-3c307a02d598/resourceGroups/rg1/providers/Microsoft.Network/publicIPAddresses/publicip1"
  }
}

nic_nsg_association_names = {
  "nic_nsg_association1" = {
    network_interface_id      = "/subscriptions/fbeab43d-0bf1-4eb0-9adf-3c307a02d598/resourceGroups/rg1/providers/Microsoft.Network/networkInterfaces/nic1"
    network_security_group_id = "/subscriptions/fbeab43d-0bf1-4eb0-9adf-3c307a02d598/resourceGroups/rg1/providers/Microsoft.Network/networkSecurityGroups/nsg1"
  }
}

public_ip_names = {
  "publicip1" = {
    name                = "publicip1"
    location            = "East US"
    resource_group_name = "rg1"
    allocation_method   = "Dynamic"
  }
}

nsg_names = {
  "nsg1" = {
    name                = "nsg1"
    location            = "East US"
    resource_group_name = "rg1"
  }
}
nsg_security_rules = {
  "nsg_rule1" = {
    name                       = "nsg_rule1"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
  "nsg_rule2" = {
    name                       = "nsg_rule2"
    priority                   = 200
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "80"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

virtual_linux_machine_names = {
  "linux_vm1" = {
    name                = "linux_vm1"
    location            = "East US"
    resource_group_name = "rg1"
    vm_size             = "Standard_B1s"
    admin_username      = "azureuser"
    admin_password      = "P@ssw0rd1234!"
    image_publisher     = "Canonical"
    image_offer         = "UbuntuServer"
    image_sku           = "18.04-LTS"
    image_version       = "latest"
  }
}