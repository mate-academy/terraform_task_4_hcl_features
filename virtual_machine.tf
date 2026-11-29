resource "azurerm_virtual_machine" "main" {
  count = length(local.vm_names)

  name                = "${var.prefix}-${local.vm_names[count.index]}"
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name

  network_interface_ids = [
    azurerm_network_interface.main[
      "${var.prefix}-${local.vm_names[count.index]}-nic"
    ].id
  ]

  vm_size = "Standard_DS1_v2"

  storage_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }

  storage_os_disk {
    name              = "${var.prefix}-${local.vm_names[count.index]}-osdisk"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }

  os_profile {
    computer_name  = "hostname-${count.index + 1}"
    admin_username = var.admin_username
    admin_password = var.admin_password
  }

  os_profile_linux_config {
    disable_password_authentication = false
  }

  tags = local.tags

  lifecycle {
    prevent_destroy = true
  }

  depends_on = [
    azurerm_network_interface_security_group_association.main
  ]
}