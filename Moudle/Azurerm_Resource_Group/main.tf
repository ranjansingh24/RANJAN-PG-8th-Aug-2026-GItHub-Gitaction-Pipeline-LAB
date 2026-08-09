resource "azurerm_resource_group" "rg" {
  for_each = var.rgdeatils
  name     = each.value.name
  location = each.value.location
}

output "resource_groups" {
  value = azurerm_resource_group.rg
}
