variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "vm_size" {
  type = string
}

variable "admin_username" {
  type = string
}

variable "public_key_path" {
  type = string
}

variable "linux_vm_names" {
  type = list(string)
}

variable "tags" {
  type = map(string)
}
variable "storage_account_blob_endpoint" {
  type = string
}