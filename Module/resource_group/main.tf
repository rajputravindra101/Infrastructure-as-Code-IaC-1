resource "azurerm_resource_group" "rg_foreach" {
  for_each = var.rg5
  name     = each.value.name
  location = each.value.location
}

