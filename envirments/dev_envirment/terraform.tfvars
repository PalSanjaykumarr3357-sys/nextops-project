rgs = {
    rg1 = {
        name     = "noida-dev-rg"
        location = "Central India"
    }
}

vnets = {
    vnet1 = {
        name                = "noida-dev-vnet"
        resource_group_name = "noida-dev-rg"
        location            = "Central India"
        address_space       = ["10.0.0.0/16"]
        dns_servers         = ["10.0.0.4", "10.0.0.5"]
    }
}

subnets = {
    subnet1 = {
        name                 = "noida-dev-subnet"
        resource_group_name  = "noida-dev-rg"
        virtual_network_name = "noida-dev-vnet"
        address_prefixes     = ["10.0.1.0/24"]
    }
}

vms = {
    vm1 = {
        name                 = "noida-dev-vm"
        resource_group_name  = "noida-dev-rg"
        location             = "Central India"
        virtual_network_name = "noida-dev-vnet"
        subnet_name          = "noida-dev-subnet"
        nic_name             = "noida-dev-nic"
        pip_name             = "noida-dev-pip"
        size                 = "Standard_B1s"
        admin_username       = "azureuser"
        admin_password       = "ChangeMe@12345!"
        caching              = "ReadWrite"
        storage_account_type = "Standard_LRS"
        publisher            = "Canonical"
        offer                = "0001-com-ubuntu-server-jammy"
        sku                  = "22_04-lts"
        version              = "latest"
    }
}
