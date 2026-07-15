resource "azurerm_availability_set" "windows_avs" {
  name                         = "8292-windows-avs"
  location                     = var.location
  resource_group_name          = var.resource_group_name

  managed                      = true
  platform_fault_domain_count  = 2
  platform_update_domain_count = 5

  tags = var.tags
}
resource "azurerm_public_ip" "windows_pip" {
  count = var.windows_vm_count
  name                = "${var.vm_name}-${count.index + 1}-pip"
  location            = var.location
  resource_group_name = var.resource_group_name

  allocation_method = "Static"
  sku               = "Standard"

  domain_name_label = "vm-${lower(var.vm_name)}-${count.index + 1}"

  tags = var.tags
}
resource "azurerm_network_interface" "windows_nic" {
  count               = var.windows_vm_count
  name                = "${var.vm_name}-${count.index + 1}-nic"
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"

    public_ip_address_id = azurerm_public_ip.windows_pip[count.index].id
  }

  tags = var.tags
}

resource "azurerm_windows_virtual_machine" "windows_vm" {
  count               = var.windows_vm_count
  name                = "${var.vm_name}-${count.index + 1}"
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = var.vm_size
  availability_set_id = azurerm_availability_set.windows_avs.id

  admin_username = var.admin_username
  admin_password = var.admin_password

  network_interface_ids = [
  azurerm_network_interface.windows_nic[count.index].id
]
  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter-azure-edition"
    version   = "latest"
  }

  boot_diagnostics {
     storage_account_uri = var.storage_account_blob_endpoint
  }

  tags = var.tags
}
resource "azurerm_virtual_machine_extension" "antimalware" {
  count = var.windows_vm_count

  name                 = "IaaSAntimalware"
  virtual_machine_id   = azurerm_windows_virtual_machine.windows_vm[count.index].id
  publisher            = "Microsoft.Azure.Security"
  type                 = "IaaSAntimalware"
  type_handler_version = "1.5"

  settings = <<SETTINGS
{
  "AntimalwareEnabled": true,
  "RealtimeProtectionEnabled": true
}
SETTINGS
}