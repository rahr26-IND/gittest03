variable "virtual_machines" {
  type = map(object({
    vm_name                            = string
    location                           = string
    resource_group_name                = string
    size                               = string
    admin_username                     = string
    admin_password                     = string
    nic_name                           = string
  }))
}
