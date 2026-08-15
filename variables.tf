variable "location" {
  default = "East US 2"
}

variable "resource_group_name" {
  default = "8292-RG"
}
variable "vnet_name" {
  default = "8292-VNET"
}

variable "subnet_name" {
  default = "8292-SUBNET"
}

variable "address_space" {
  default = ["10.0.0.0/16"]
}

variable "subnet_prefix" {
  default = ["10.0.1.0/24"]
}
variable "nsg_name" {
  default = "8292-NSG"
}
variable "storage_account_name" {
  default = "st8292terraform01234"
}

variable "log_analytics_name" {
  default = "8292-loganalytics"
}

variable "recovery_vault_name" {
  default = "rv-8292"
}
variable "linux_vm_names" {
  default = [
    "8292-linux1",
    "8292-linux2",
    "8292-linux3"
  ]
}

variable "vm_size" {
  default = "Standard_D2s_v3"
}

variable "admin_username" {
  default = "azureuser"
}

variable "public_key_path" {
  default = "~/.ssh/id_rsa.pub"
}
variable "windows_vm_name" {
  default = "8292-win"
}

variable "windows_vm_size" {
  default = "Standard_D2s_v3"
}

variable "windows_admin_username" {
  default = "azureuser"
}

variable "windows_admin_password" {
  default   = "P@ssw0rd12345!"
  sensitive = true
}
variable "load_balancer_name" {
  default = "8292-lb"
}

variable "load_balancer_public_ip_name" {
  default = "8292-lb-pip"
}
variable "postgres_server_name" {
  default = "pg8292server"
}

variable "postgres_database_name" {
  default = "assignmentdb"
}

variable "postgres_admin_username" {
  default = "pgadmin"
}

variable "postgres_admin_password" {
  default   = "P@ssword12345!"
  sensitive = true
}
variable "windows_vm_count" {
  default = 1
}