data "azurerm_resource_group" "rg" {
  for_each = var.bastiondetails
  name     = each.value.resource_group_name
}

data "azurerm_subnet" "subnet" {
  for_each             = var.bastiondetails
  name                 = each.value.subnet_name
  virtual_network_name = each.value.virtual_network_name
  resource_group_name  = each.value.resource_group_name
}

data "azurerm_public_ip" "pip" {
  for_each            = var.bastiondetails
  name                = each.value.public_ip_name
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_bastion_host" "bastion" {
  for_each            = var.bastiondetails
  name                = each.value.name
  location            = data.azurerm_resource_group.rg[each.key].location
  resource_group_name = data.azurerm_resource_group.rg[each.key].name

  ip_configuration {
    name                 = "configuration"
    subnet_id            = data.azurerm_subnet.subnet[each.key].id
    public_ip_address_id = data.azurerm_public_ip.pip[each.key].id
  }
}

output "bastions" {
  value = azurerm_bastion_host.bastion
}
