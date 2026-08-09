data "azurerm_resource_group" "rg" {
  for_each = var.vnetdetails
  name     = each.value.resource_group_name
}

resource "azurerm_virtual_network" "vnet" {
  for_each            = var.vnetdetails
  name                = each.value.name
  location            = data.azurerm_resource_group.rg[each.key].location
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  address_space       = each.value.address_space
}

output "vnets" {
  value = azurerm_virtual_network.vnet
}
