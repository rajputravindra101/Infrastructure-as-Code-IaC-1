resource "azurerm_network_security_group" "nsg_foreach" {

  for_each = var.nsg
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  security_rule {
    name                       = "Allow-SSH"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
  }



resource "azurerm_subnet_network_security_group_association" "nsg_association_foreach" {
  subnet_id                 = var.subnet_id
  network_security_group_id = var.network_security_group_id
}


output "nsg_id" {
  value = azurerm_network_security_group.nsg_foreach["nsg11"].id
}