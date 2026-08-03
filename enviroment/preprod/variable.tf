variable "rgs" {}

variable "vnets" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
  }))
  description = "Virtual networks with address space"
}

variable "snets" {
  type = map(object({
    name                 = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = list(string)
  }))
  description = "Subnets with parent VNet and CIDR blocks"
}

variable "pips" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    allocation_method   = string
  }))
  description = "Public IPs with allocation method"
}

variable "nics" {
  type = map(object({
    name                 = string
    location             = string
    resource_group_name  = string
    subnet_name          = string
    public_ip_name       = string
    virtual_network_name = string
  }))
  description = "Network interfaces linked to subnet and public IP"
}

variable "vms" {
  type = map(object({
    vm_name             = string
    location            = string
    resource_group_name = string
    size                = string
    admin_username      = string
    admin_password      = string
    nic_name            = string
  }))
  description = "Virtual machines with size, credentials, and NIC"
}
