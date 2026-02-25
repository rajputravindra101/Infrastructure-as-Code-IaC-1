resource "azurerm_subnet" "subnet_foreach" {
  for_each = var.subnet
  name                 = each.value.name
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
  address_prefixes     = each.value.address_prefixes       #["10.0.2.0/24"]
  # service_endpoints    = each.value.service_endpoints     #["Microsoft.Sql", "Microsoft.Storage"]
}

output "subnet_ids" {
  value = { for k, v in azurerm_subnet.subnet_foreach : k => v.id }
}


output "subnet_id" {
  value = azurerm_subnet.subnet_foreach["subnet11"].id
}
# output "subnet_id" {
#   value = data.azurerm_subnet.subnet_foreach.id
# }