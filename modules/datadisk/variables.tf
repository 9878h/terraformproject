variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "linux_vm_ids" {
  type = map(string)
}

variable "windows_vm_id" {
  type = string
}

variable "tags" {
  type = map(string)
}
variable "linux_vm_names" {
  type = set(string)
}