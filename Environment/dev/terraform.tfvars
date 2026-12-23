rg_names = {
  dev-rg = {
    name     = "dev-rg"
    location = "centralindia"
  }
}

vnet_names = {
  vnet1 = {
    name                = "vnet1"
    location            = "centralindia"
    resource_group_name = "dev-rg"
    address_space       = ["10.143.0.0/16"]
  }
}

subnet_names = {
  subnet1 = {
    name                 = "subnet1"
    resource_group_name  = "dev-rg"
    virtual_network_name = "vnet1"
    address_prefixes     = ["10.143.0.0/22"]
  }
}

nic_names = {
  "nic1" = {
    name                          = "nic1"
    location                      = "centralindia"
    resource_group_name           = "dev-rg"
    ip_configuration_name         = "ipconfig1"
    subnet_id                     = "/subscriptions/fbeab43d-0bf1-4eb0-9adf-3c307a02d598/resourceGroups/dev-rg/providers/Microsoft.Network/virtualNetworks/vnet1/subnets/subnet1"
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = "/subscriptions/fbeab43d-0bf1-4eb0-9adf-3c307a02d598/resourceGroups/dev-rg/providers/Microsoft.Network/publicIPAddresses/publicip1"
  }
}

nic_nsg_association_names = {
  "nic_nsg_association1" = {
    network_interface_id      = "/subscriptions/fbeab43d-0bf1-4eb0-9adf-3c307a02d598/resourceGroups/dev-rg/providers/Microsoft.Network/networkInterfaces/nic1"
    network_security_group_id = "/subscriptions/fbeab43d-0bf1-4eb0-9adf-3c307a02d598/resourceGroups/dev-rg/providers/Microsoft.Network/networkSecurityGroups/nsg1"
  }
}

public_ip_names = {
  "publicip1" = {
    name                = "publicip1"
    location            = "centralindia"
    resource_group_name = "dev-rg"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

nsg_names = {
  "nsg1" = {
    name                = "nsg1"
    location            = "centralindia"
    resource_group_name = "dev-rg"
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

Key Vault example: replace the placeholders, then uncomment both blocks.

keyvault_names = {
  app = {
    name                = "REPLACE_WITH_GLOBALLY_UNIQUE_VAULT_NAME"
    location            = "centralindia"
    resource_group_name = "dev-rg"
    tenant_id           = "REPLACE_WITH_AZURE_TENANT_ID"
    sku_name            = "standard"
  }
}

key_vault_vm_access = {
  app_vm = {
    key_vault_key = "app"
    vm_key        = "nic1"
  }
}

virtual_linux_machine_names = {
  "nic1" = {
    name                            = "linuxvm1"
    location                        = "centralindia"
    resource_group_name             = "dev-rg"
    vm_size                         = "Standard_B2ats_v2"
    admin_username                  = "azureuser"
    disable_password_authentication = false
    image_publisher                 = "Canonical"
    image_offer                     = "0001-com-ubuntu-server-jammy"
    image_sku                       = "22_04-lts-gen2"
    image_version                   = "latest"
    cache                           = "ReadWrite"
    storage_account_type            = "Standard_LRS"
    secret_name                     = "linuxvm1-secret"
    password_length                 = 12
  }
}
