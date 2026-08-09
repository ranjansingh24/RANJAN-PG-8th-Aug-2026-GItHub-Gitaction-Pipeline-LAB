rgdeatils = {
  rg1 = {
    name     = "Ranjan_PG_1724"
    location = "Japan East"
  }
}

vnetdetails = {
  vnet1 = {
    name                = "dev-vnet"
    resource_group_name = "Ranjan_PG_1724"
    address_space       = ["10.0.0.0/16"]
    location            = "Japan East"
  }
}

sunbnetdetails = {
  subnet1 = {
    name                 = "dev-subnet"
    virtual_network_name = "dev-vnet"
    resource_group_name  = "Ranjan_PG_1724"
    address_prefixes     = ["10.0.1.0/24"]
  }
  bastion_subnet = {
    name                 = "AzureBastionSubnet"
    virtual_network_name = "dev-vnet"
    resource_group_name  = "Ranjan_PG_1724"
    address_prefixes     = ["10.0.2.0/24"]
  }
}

publicipdetails = {
  bastion_pip = {
    name                = "bastion-pip"
    resource_group_name = "Ranjan_PG_1724"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

nicdetails = {
  nic1 = {
    name                 = "dev-nic"
    resource_group_name  = "Ranjan_PG_1724"
    virtual_network_name = "dev-vnet"
    subnet_name          = "dev-subnet"
  }
  nic2 = {
    name                 = "dev-nic2"
    resource_group_name  = "Ranjan_PG_1724"
    virtual_network_name = "dev-vnet"
    subnet_name          = "dev-subnet"
  }
  nic3 = {
    name                 = "dev-nic3"
    resource_group_name  = "Ranjan_PG_1724"
    virtual_network_name = "dev-vnet"
    subnet_name          = "dev-subnet"
  }
}

nsgdetails = {
  nsg1 = {
    name                = "dev-nsg"
    resource_group_name = "Ranjan_PG_1724"
    security_rules = [
      {
        name                       = "AllowSSH"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "22"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      },
      {
        name                       = "AllowHTTP"
        priority                   = 110
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
      }
    ]
  }
}

bastiondetails = {
  bastion1 = {
    name                 = "dev-bastion"
    resource_group_name  = "Ranjan_PG_1724"
    virtual_network_name = "dev-vnet"
    subnet_name          = "AzureBastionSubnet"
    public_ip_name       = "bastion-pip"
  }
}

vmdetails = {
  vm1 = {
    name                = "dev-vm"
    resource_group_name = "Ranjan_PG_1724"
    nic_name            = "dev-nic"
    size                = "Standard_D2s_v3"
    admin_username      = "azureuser"
    admin_password      = "ComplexPassword123!"
  }
  vm2 = {
    name                = "dev-vm2"
    resource_group_name = "Ranjan_PG_1724"
    nic_name            = "dev-nic2"
    size                = "Standard_D2s_v3"
    admin_username      = "azureuser"
    admin_password      = "ComplexPassword123!"
  }
  vm3 = {
    name                = "dev-vm3"
    resource_group_name = "Ranjan_PG_1724"
    nic_name            = "dev-nic3"
    size                = "Standard_D2s_v3"
    admin_username      = "azureuser"
    admin_password      = "ComplexPassword123!"
  }
}

storagedetails = {
  stg1 = {
    name                     = "devstorageacct12938"
    resource_group_name      = "Ranjan_PG_1724"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

storagecontainer = {
  sc1 = {
    name                  = "dev-container"
    container_access_type = "private"
  }
}

natdetails = {
  nat1 = {
    name                 = "dev-nat-gw"
    resource_group_name  = "Ranjan_PG_1724"
    virtual_network_name = "dev-vnet"
    subnet_name          = "dev-subnet"
  }
}

lbdetails = {
  lb1 = {
    name                = "dev-lb"
    resource_group_name = "Ranjan_PG_1724"
    nic_name            = "dev-nic"
  }
}

