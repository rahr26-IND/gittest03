variable "rgs" {
  description = "Map of Resource Groups"
  type = map(object({
    rg_name  = string
    location = string
  }))
}