resource "azurerm_key_vault" "keyvault" {
  for_each                    = var.keyvault_names
  name                        = each.value.name
  location                    = each.value.location
  resource_group_name         = each.value.resource_group_name
  tenant_id                   = each.value.tenant_id
  sku_name                    = each.value.sku_name
  rbac_authorization_enabled  = true
  soft_delete_retention_days  = 90
  purge_protection_enabled    = true
}

variable "keyvault_names" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    tenant_id           = string
    sku_name            = string
  }))
}