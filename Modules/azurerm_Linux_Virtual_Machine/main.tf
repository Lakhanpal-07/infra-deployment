# Role assignment for Key Vault Secrets User role to the Linux VM's managed identity

resource "azurerm_role_assignment" "key_vault_secrets_user" {
  for_each                         = var.key_vault_vm_access
  scope                            = data.azurerm_key_vault.keyvault[each.value.key_vault_key].id
  role_definition_name             = "Key Vault Secrets User"
  principal_id                     = azurerm_linux_virtual_machine.linux_vm[each.value.vm_key].identity[0].principal_id
  principal_type                   = "ServicePrincipal"
  skip_service_principal_aad_check = true
}

# Random password generation for Linux VM admin password

resource "azurerm_random_password" "password" {
  for_each = var.linux_vm_name
  length   = each.value.password_length
  special  = true
}

# random password is stored in Key Vault as a secret for the Linux VM admin password

resource "azurerm_key_vault_secret" "linux_vm_admin_password" {
  for_each     = var.linux_vm_name
  name         = each.value.secret_name
  value        = azurerm_random_password.password[each.key].result
  key_vault_id = data.azurerm_key_vault.keyvault[each.value.key_vault_key].id
  content_type = "text/plain"
}


# Linux VM resource definition

resource "azurerm_linux_virtual_machine" "linux_vm" {
  for_each                        = var.linux_vm_name
  name                            = each.value.name
  resource_group_name             = each.value.resource_group_name
  location                        = each.value.location
  size                            = each.value.vm_size
  admin_username                  = each.value.admin_username
  admin_password                  = data.azurerm_key_vault_secret.linux_vm_admin_password[each.key].value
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



