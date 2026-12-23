variable "nic_names" {
  type = map(object({
    name                = string
    resource_group_name = string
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
}

variable "key_vault_vm_access" {
  type = map(object({
    key_vault_key = string
    vm_key        = string
  }))
}


variable "linux_vm_names" {
  type = map(object({
    name                            = string
    resource_group_name             = string
    location                        = string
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

