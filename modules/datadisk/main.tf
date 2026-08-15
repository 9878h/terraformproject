resource "azurerm_managed_disk" "linux_disk" {

  for_each = toset(var.linux_vm_names)

  name                = "${each.key}-disk"
  location            = var.location
  resource_group_name = var.resource_group_name

  storage_account_type = "Standard_LRS"
  create_option        = "Empty"
  disk_size_gb         = 10

  tags = var.tags
}

resource "azurerm_virtual_machine_data_disk_attachment" "linux_attach" {

  for_each = toset(var.linux_vm_names)

  managed_disk_id    = azurerm_managed_disk.linux_disk[each.key].id
  virtual_machine_id = var.linux_vm_ids[each.key]

  lun     = 0
  caching = "ReadWrite"
}
