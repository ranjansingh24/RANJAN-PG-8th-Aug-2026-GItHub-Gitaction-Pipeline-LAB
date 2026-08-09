data "azurerm_resource_group" "rg" {
  for_each = var.lbdetails
  name     = each.value.resource_group_name
}

data "azurerm_network_interface" "nic" {
  for_each            = var.lbdetails
  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_public_ip" "lb_pip" {
  for_each            = var.lbdetails
  name                = "${each.value.name}-pip"
  location            = data.azurerm_resource_group.rg[each.key].location
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  allocation_method   = "Static"
  sku                 = "Standard"
}

resource "azurerm_lb" "lb" {
  for_each            = var.lbdetails
  name                = each.value.name
  location            = data.azurerm_resource_group.rg[each.key].location
  resource_group_name = data.azurerm_resource_group.rg[each.key].name
  sku                 = "Standard"

  frontend_ip_configuration {
    name                 = "PublicIPAddress"
    public_ip_address_id = azurerm_public_ip.lb_pip[each.key].id
  }
}

resource "azurerm_lb_backend_address_pool" "backend_pool" {
  for_each        = var.lbdetails
  name            = "BackEndAddressPool"
  loadbalancer_id = azurerm_lb.lb[each.key].id
}

resource "azurerm_network_interface_backend_address_pool_association" "nic_lb_assoc" {
  for_each                = var.lbdetails
  network_interface_id    = data.azurerm_network_interface.nic[each.key].id
  ip_configuration_name   = "internal"
  backend_address_pool_id = azurerm_lb_backend_address_pool.backend_pool[each.key].id
}

resource "azurerm_lb_probe" "hp" {
  for_each        = var.lbdetails
  name            = "http-running-probe"
  loadbalancer_id = azurerm_lb.lb[each.key].id
  port            = 80
  protocol        = "Tcp"
}

resource "azurerm_lb_rule" "lb_rule" {
  for_each                       = var.lbdetails
  name                           = "LBRule"
  loadbalancer_id                = azurerm_lb.lb[each.key].id
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 80
  frontend_ip_configuration_name = "PublicIPAddress"
  backend_address_pool_ids       = [azurerm_lb_backend_address_pool.backend_pool[each.key].id]
  probe_id                       = azurerm_lb_probe.hp[each.key].id
}

output "load_balancers" {
  value = azurerm_lb.lb
}
