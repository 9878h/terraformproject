module "resource_group" {

  source = "./modules/rgroup"

  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = local.common_tags

}
module "network" {

  source = "./modules/network"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  vnet_name     = var.vnet_name
  subnet_name   = var.subnet_name
  address_space = var.address_space
  subnet_prefix = var.subnet_prefix
  nsg_name      = var.nsg_name
  tags          = local.common_tags

}
module "common" {

  source = "./modules/common"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  storage_account_name = var.storage_account_name
  log_analytics_name   = var.log_analytics_name
  recovery_vault_name  = var.recovery_vault_name

  tags = local.common_tags
}
module "vmlinux" {

  source = "./modules/vmlinux"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  subnet_id = module.network.subnet_id

  vm_size         = var.vm_size
  admin_username  = var.admin_username
  public_key_path = var.public_key_path

  linux_vm_names                = var.linux_vm_names
  storage_account_blob_endpoint = module.common.storage_account_blob_endpoint
  tags                          = local.common_tags
}
module "vmwindows" {

  source = "./modules/vmwindows"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location
  subnet_id           = module.network.subnet_id

  vm_name                       = var.windows_vm_name
  vm_size                       = var.windows_vm_size
  admin_username                = var.windows_admin_username
  admin_password                = var.windows_admin_password
  storage_account_blob_endpoint = module.common.storage_account_blob_endpoint
  tags                          = local.common_tags
}
module "datadisk" {

  source = "./modules/datadisk"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  linux_vm_names = var.linux_vm_names
  linux_vm_ids   = module.vmlinux.linux_vm_ids
  windows_vm_id  = module.vmwindows.windows_vm_id[0]

  tags = local.common_tags
}
module "loadbalancer" {

  source = "./modules/loadbalancer"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  public_ip_name     = var.load_balancer_public_ip_name
  load_balancer_name = var.load_balancer_name

  linux_vm_names = var.linux_vm_names
  linux_nic_ids  = module.vmlinux.linux_nic_ids

  tags = local.common_tags
}
module "database" {

  source = "./modules/database"

  resource_group_name = module.resource_group.resource_group_name
  location            = var.location

  server_name    = var.postgres_server_name
  database_name  = var.postgres_database_name
  admin_username = var.postgres_admin_username
  admin_password = var.postgres_admin_password

  tags = local.common_tags
}