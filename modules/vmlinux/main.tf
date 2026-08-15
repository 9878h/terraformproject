resource "azurerm_availability_set" "linux_avs" {
  name                         = "8292-linux-avs"
  location                     = var.location
  resource_group_name          = var.resource_group_name
  managed                      = true
  platform_fault_domain_count  = 2
  platform_update_domain_count = 5

  tags = var.tags
}
resource "azurerm_public_ip" "linux_pip" {

  for_each = toset(var.linux_vm_names)

  name                = "${each.key}-pip"
  location            = var.location
  resource_group_name = var.resource_group_name

  allocation_method = "Static"
  sku               = "Standard"

  domain_name_label = "vm-${lower(each.key)}"

  tags = var.tags
}
resource "azurerm_network_interface" "linux_nic" {

  for_each = toset(var.linux_vm_names)

  name                = "${each.key}-nic"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {

    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"

    public_ip_address_id = azurerm_public_ip.linux_pip[each.key].id
  }

  tags = var.tags
}
resource "azurerm_linux_virtual_machine" "linux_vm" {

  for_each = toset(var.linux_vm_names)

  name                = each.key
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = var.vm_size

  admin_username = var.admin_username

  network_interface_ids = [
    azurerm_network_interface.linux_nic[each.key].id
  ]

  availability_set_id = azurerm_availability_set.linux_avs.id

  disable_password_authentication = true

  admin_ssh_key {
    username   = var.admin_username
    public_key = file(var.public_key_path)
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  boot_diagnostics {
    storage_account_uri = var.storage_account_blob_endpoint
  }

  tags = var.tags
}
resource "azurerm_virtual_machine_extension" "network_watcher" {

  for_each             = toset(var.linux_vm_names)
  name                 = "NetworkWatcherAgentLinux"
  virtual_machine_id   = azurerm_linux_virtual_machine.linux_vm[each.key].id
  publisher            = "Microsoft.Azure.NetworkWatcher"
  type                 = "NetworkWatcherAgentLinux"
  type_handler_version = "1.4"

  settings = <<SETTINGS
{}
SETTINGS
}
resource "azurerm_virtual_machine_extension" "azure_monitor" {

  for_each = toset(var.linux_vm_names)

  name                 = "AzureMonitorLinuxAgent"
  virtual_machine_id   = azurerm_linux_virtual_machine.linux_vm[each.key].id
  publisher            = "Microsoft.Azure.Monitor"
  type                 = "AzureMonitorLinuxAgent"
  type_handler_version = "1.43"

  settings = <<SETTINGS
{}
SETTINGS
}