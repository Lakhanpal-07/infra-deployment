# data block for NIC and Key Vault resources to retrieve their IDs for use in the Linux VM resource

data "azurerm_network_interface" "nic" {
  for_each            = var.nic_names
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_key_vault" "keyvault" {
  for_each            = var.keyvault_names
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
}

data "azurerm_key_vault_secret" "linux_vm_admin_password" {
  for_each     = var.linux_vm_name
  name         = each.value.secret_name
  key_vault_id = data.azurerm_key_vault.keyvault[each.value.key_vault_key].id
}
