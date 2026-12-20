variable "linux_vm_name" {
  type = map(object({
    name                = string
    resource_group_name = string
    location            = string
    vm_size             = string
    admin_username      = string
    image_publisher     = string
    image_offer         = string
    image_sku           = string
    image_version       = string
  }))
}

variable "nic_names" {
  type = map(object({
    name                = string
    resource_group_name = string
  }))
}
