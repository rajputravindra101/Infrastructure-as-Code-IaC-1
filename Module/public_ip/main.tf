resource "azurerm_public_ip" "public_ip_foreach" {
  for_each = var.public_ip
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  allocation_method   = each.value.allocation_method    #"Static"

}


output "public_ip_id" {
  value = azurerm_public_ip.public_ip_foreach["pip11"].id
}