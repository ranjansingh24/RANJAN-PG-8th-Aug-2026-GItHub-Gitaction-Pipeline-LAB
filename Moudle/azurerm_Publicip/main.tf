data "azurerm_resource_group" "rg" {
  for_each = var.publicipdetails
  name     = each.value.resource_group_name
}

resource "azurerm_public_ip" "pip" {
  for_each            = var.publicipdetails
  name                = each.value.name
  location            = data.azurerm_resource_group.rg[each.key].location
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  allocation_method   = each.value.allocation_method
  sku                 = each.value.sku
}

output "public_ips" {
  value = azurerm_public_ip.pip
}
