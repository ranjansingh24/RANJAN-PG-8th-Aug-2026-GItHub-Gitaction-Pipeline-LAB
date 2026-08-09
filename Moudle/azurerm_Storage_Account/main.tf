data "azurerm_resource_group" "rg" {
  for_each = var.storagedetails
  name     = each.value.resource_group_name
}

resource "azurerm_storage_account" "storage" {
  for_each                 = var.storagedetails
  name                     = each.value.name
  resource_group_name      = data.azurerm_resource_group.rg[each.key].name
  location                 = data.azurerm_resource_group.rg[each.key].location
  account_tier             = each.value.account_tier
  account_replication_type = each.value.account_replication_type
}

output "storage_account_ids" {
  value = { for k, v in azurerm_storage_account.storage : k => v.id }
}
