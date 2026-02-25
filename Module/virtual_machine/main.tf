resource "azurerm_virtual_machine" "vm_foreach" {
  for_each = var.vm
  name                  = each.value.name
  location              = each.value.location
  resource_group_name   = each.value.resource_group_name
  # network_interface_ids = each.value.network_interface_ids
  vm_size               = each.value.vm_size              #"Standard_DS1_v2"

   network_interface_ids = [var.nic_ids[keys(var.nic_ids)[0]]]


  storage_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
  storage_os_disk {
    name              = "myosdisk1"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
  os_profile {
  computer_name  = "hostname"
  admin_username = var.admin_username
  admin_password = var.admin_password
}
  os_profile_linux_config {
    disable_password_authentication = false
  }

}