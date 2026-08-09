resource "azurerm_storage_container" "container" {
  for_each              = var.storagecontainer
  name                  = each.value.name
  storage_account_id    = each.value.storage_account_id
  container_access_type = each.value.container_access_type
}

output "containers" {
  value = { for k, v in azurerm_storage_container.container : k => v.id }
}

