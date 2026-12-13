rgs = {
    rg1 = {
        name     = "noida-prod-rg"
        location = "Central India"
    }
}

vnets = {
    vnet1 = {
        name                = "noida-prod-vnet"
        resource_group_name = "noida-prod-rg"
        location            = "Central India"
        address_space       = ["10.1.0.0/16"]
        dns_servers         = ["10.1.0.4", "10.1.0.5"]
    }
}

subnets = {
    subnet1 = {
        name                 = "noida-prod-subnet"
        resource_group_name  = "noida-prod-rg"
        virtual_network_name = "noida-prod-vnet"
        address_prefixes     = ["10.1.1.0/24"]
    }
}

vms = {
    vm1 = {
        name                 = "noida-prod-vm"
        resource_group_name  = "noida-prod-rg"
        location             = "Central India"
        virtual_network_name = "noida-prod-vnet"
        subnet_name          = "noida-prod-subnet"
        nic_name             = "noida-prod-nic"
        pip_name             = "noida-prod-pip"
        size                 = "Standard_B2s"
        admin_username       = "azureuser"
        admin_password       = "ChangeMe@12345!"
        caching              = "ReadWrite"
        storage_account_type = "StandardSSD_LRS"
        publisher            = "Canonical"
        offer                = "0001-com-ubuntu-server-jammy"
        sku                  = "22_04-lts"
        version              = "latest"
    }
}
