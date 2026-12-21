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

resource "azurerm_linux_virtual_machine" "linux_vm" {
  for_each                        = var.linux_vm_name
  name                            = each.value.name
  resource_group_name             = each.value.resource_group_name
  location                        = each.value.location
  size                            = each.value.vm_size
  admin_username                  = each.value.admin_username
  admin_password                  = each.value.admin_password
  disable_password_authentication = each.value.disable_password_authentication
  identity {
    type = "SystemAssigned"
  }
  network_interface_ids = [
    data.azurerm_network_interface.nic[each.key].id,
  ]

  os_disk {
    caching              = each.value.cache
    storage_account_type = each.value.storage_account_type
  }

  source_image_reference {
    publisher = each.value.image_publisher
    offer     = each.value.image_offer
    sku       = each.value.image_sku
    version   = each.value.image_version
  }

}

resource "azurerm_role_assignment" "key_vault_secrets_user" {
  for_each                         = var.key_vault_vm_access
  scope                            = data.azurerm_key_vault.keyvault[each.value.key_vault_key].id
  role_definition_name             = "Key Vault Secrets User"
  principal_id                     = azurerm_linux_virtual_machine.linux_vm[each.value.vm_key].identity[0].principal_id
  principal_type                   = "ServicePrincipal"
  skip_service_principal_aad_check = true
}

