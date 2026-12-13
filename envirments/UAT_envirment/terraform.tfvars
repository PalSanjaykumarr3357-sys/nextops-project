rgs = {
    rg1 = {
        name     = "noida-uat-rg"
        location = "Central India"
    }
}

vnets = {
    vnet1 = {
        name                = "noida-uat-vnet"
        resource_group_name = "noida-uat-rg"
        location            = "Central India"
        address_space       = ["10.2.0.0/16"]
        dns_servers         = ["10.2.0.4", "10.2.0.5"]
    }
}

subnets = {
    subnet1 = {
        name                 = "noida-uat-subnet"
        resource_group_name  = "noida-uat-rg"
        virtual_network_name = "noida-uat-vnet"
        address_prefixes     = ["10.2.1.0/24"]
    }
}

vms = {
    vm1 = {
        name                 = "noida-uat-vm"
        resource_group_name  = "noida-uat-rg"
        location             = "Central India"
        virtual_network_name = "noida-uat-vnet"
        subnet_name          = "noida-uat-subnet"
        nic_name             = "noida-uat-nic"
        pip_name             = "noida-uat-pip"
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
