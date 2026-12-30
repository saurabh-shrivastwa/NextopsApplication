rgs = {
  rg1 = {
    name     = "dev-rg"
    location = "eastus"
    tags = {
      environment = "dev"
    }
  }
}
vnets = {
  vnet1 = {
    name                = "dev-vnet"
    location            = "eastus"
    resource_group_name = "dev-rg"
    address_space       = ["10.0.0.0/16"]
  }
}
subnets = {
  subnet1 = {
    name                 = "dev-subnet"
    resource_group_name  = "dev-rg"
    virtual_network_name = "dev-vnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
}
pips = {
  pip1 = {
    name                = "dev-vm-pip"
    resource_group_name = "dev-rg"
    location            = "eastus"
    allocation_method   = "Static"
    tags = {
      environment = "dev"
    }
  }
}
nics = {
  nics1 = {
    name                = "dev-nic"
    location            = "eastus"
    resource_group_name = "dev-rg"
    subnet_key          = "subnet1"

    ip_configuration = {
      name                          = "nic-ip-config"
      private_ip_address_allocation = "Dynamic"
    }
  }
}
nsgs = {
  nsg1 = {
    name                = "nextops-nsg"
    location            = "eastus"
    resource_group_name = "dev-rg"

    security_rule = {
      name                       = "nsg-security-rule"
      priority                   = 100
      direction                  = "Inbound"
      access                     = "Allow"
      protocol                   = "Tcp"
      source_port_range          = "*"
      destination_port_ranges    = ["22", "443", "8080"]
      source_address_prefix      = "*"
      destination_address_prefix = "*"
    }
    tags = {
      environment = "dev"
    }
  }
}
associations = {
  association1 = {
    subnet_key = "subnet1"
    nsg_key    = "nsg1"
  }
}
vms = {
  vm1 = {
    name                = "dev-vm"
    location            = "eastus"
    resource_group_name = "dev-rg"
    nic_key             = "nics1"
    vm_size             = "Standard_DS1_v2"

    storage_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }
    storage_os_disk = {
      name              = "myosdisk1"
      caching           = "ReadWrite"
      create_option     = "FromImage"
      managed_disk_type = "Standard_LRS"
    }
    os_profile = {
      computer_name  = "hostname"
      admin_username = "azureuser"
      admin_password = "admin@123456789"
    }
    os_profile_linux_config = {
      disable_password_authentication = false
    }
    tags = {
      environment = "dev"
    }
  }
}
