resource "azurerm_network_interface" "nic_foreach" {
  for_each = var.nic
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_ids[keys(var.subnet_ids)[0]]  # dynamically le raha hai              #"/subscriptions/5f0130c4-e71c-427a-8b63-cdb4d2c9c114/resourceGroups/foreach_test_rg1/providers/Microsoft.Network/virtualNetworks/vnet_foreach/subnets/subnet_foreach"
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.public_ip_id
  }
}


output "nic_ids" {
  value = { for k, v in azurerm_network_interface.nic_foreach : k => v.id }
}

# data "azurerm_network_interface" "data_nic" {
#   name                = "data-nic"
#   resource_group_name = "foreach_test_rg1"
# }

# output "network_interface_id" {
#   value = data.azurerm_network_interface.data_nic.id
# }

# output "nic_id" {
#   description = "The ID of the network interface"
#   value       = azurerm_network_interface.nic_foreach.id
# }



# output "rg-id" {
#   value = { for resourcegroups, rgs in azurerm_resource_group.rg : resourcegroups => rgs.id }
# }

# #for resourcegroup
# #resourcegroup    #variable block name   

# #rgs in azurerm_resource_group.rg
# #azurerm_resource_group.rgs     #Resorce Block address


# #resourcegroup => rgs.id 
# ##for resourcegroup => #rgs in azurerm_resource_group.rg