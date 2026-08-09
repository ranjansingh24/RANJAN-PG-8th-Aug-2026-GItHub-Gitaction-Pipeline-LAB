data "azurerm_resource_group" "rg" {
  for_each = var.vmdetails
  name     = each.value.resource_group_name
}

data "azurerm_network_interface" "nic" {
  for_each            = var.vmdetails
  name                = each.value.nic_name
  resource_group_name = each.value.resource_group_name
}

resource "azurerm_linux_virtual_machine" "vm" {
  for_each                        = var.vmdetails
  name                            = each.value.name
  resource_group_name             = data.azurerm_resource_group.rg[each.key].name
  location                        = data.azurerm_resource_group.rg[each.key].location
  size                            = each.value.size
  admin_username                  = each.value.admin_username
  admin_password                  = each.value.admin_password
  disable_password_authentication = false
  network_interface_ids           = [data.azurerm_network_interface.nic[each.key].id]

  custom_data = base64encode(<<-EOF
    #!/bin/bash
    sudo apt-get update -y
    sudo apt-get install -y nginx
    sudo systemctl start nginx
    sudo systemctl enable nginx
  EOF
  )

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}

output "vms" {
  value = { for k, v in azurerm_linux_virtual_machine.vm : k => v.id }
}

