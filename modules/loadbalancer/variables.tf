variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "public_ip_name" {
  type = string
}

variable "load_balancer_name" {
  type = string
}

variable "tags" {
  type = map(string)
}
variable "linux_nic_ids" {
  type = map(string)
}
variable "linux_vm_names" {
  type = set(string)
}