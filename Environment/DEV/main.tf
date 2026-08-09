# Azure Infrastructure Modules Configuration for DEV Environment
module "resource_azurerm_resource_group" {
  source    = "../../Moudle/Azurerm_Resource_Group"
  rgdeatils = var.rgdeatils
}
module "Vnet" {
  source      = "../../Moudle/Azurerm_Virtual_Network"
  depends_on  = [module.resource_azurerm_resource_group]
  vnetdetails = var.vnetdetails
}
module "sunbet" {
  source         = "../../Moudle/Azurerm_Subnet"
  depends_on     = [module.Vnet]
  sunbnetdetails = var.sunbnetdetails
}
module "NIC" {
  source     = "../../Moudle/azurerm_network_interface"
  depends_on = [module.sunbet, module.PIP]
  nicdetails = var.nicdetails
}
module "PIP" {
  source          = "../../Moudle/azurerm_Publicip"
  depends_on      = [module.sunbet]
  publicipdetails = var.publicipdetails
}
module "nsg" {
  source     = "../../Moudle/azurerm_network_security_group"
  depends_on = [module.NIC]
  nsgdetails = var.nsgdetails
}
module "namebastion" {
  source         = "../../Moudle/azurerm_Bastions"
  depends_on     = [module.sunbet, module.PIP]
  bastiondetails = var.bastiondetails

}
module "vm" {
  source     = "../../Moudle/azurerm_virtual_machine"
  depends_on = [module.NIC]
  vmdetails  = var.vmdetails
}

module "storage" {
  source         = "../../Moudle/azurerm_Storage_Account"
  depends_on     = [module.resource_azurerm_resource_group]
  storagedetails = var.storagedetails
}

module "container" {

  source = "../../Moudle/azurerm_Storage_Container"

  depends_on = [module.storage]

  storagecontainer = {
    for k, v in var.storagecontainer :

    k => merge(v, {
      storage_account_id = module.storage.storage_account_ids["stg1"]
    })
  }

}

module "nat_gateway" {
  source     = "../../Moudle/azurerm_nat_gateway"
  depends_on = [module.sunbet]
  natdetails = var.natdetails
}

module "load_balancer" {
  source     = "../../Moudle/azurerm_lb"
  depends_on = [module.NIC]
  lbdetails  = var.lbdetails
}
