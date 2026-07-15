output "resource_group_name" {

  value = module.resource_group.resource_group_name

}

output "resource_group_location" {

  value = module.resource_group.resource_group_location

}
output "virtual_network_name" {
  value = module.network.vnet_name
}
output "subnet_name" {
  value = module.network.subnet_name
}
output "storage_account_name" {
  value = module.common.storage_account_name
}

output "log_analytics_name" {
  value = module.common.log_analytics_name
}

output "recovery_vault_name" {
  value = module.common.recovery_vault_name
}
output "linux_vm_names" {
  value = module.vmlinux.linux_vm_names
}

output "linux_private_ips" {
  value = module.vmlinux.linux_private_ips
}

output "linux_public_ips" {
  value = module.vmlinux.linux_public_ips
}
output "windows_vm_name" {
  value = module.vmwindows.windows_vm_name
}

output "windows_private_ip" {
  value = module.vmwindows.windows_private_ip
}

output "windows_public_ip" {
  value = module.vmwindows.windows_public_ip
}
output "load_balancer_name" {
  value = module.loadbalancer.load_balancer_name
}
output "database_server_name" {
  value = module.database.database_server_name
}

output "database_name" {
  value = module.database.database_name
}
output "linux_fqdns" {
  value = module.vmlinux.linux_fqdns
}

output "windows_fqdn" {
  value = module.vmwindows.windows_fqdn
}