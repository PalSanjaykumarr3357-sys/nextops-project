data "azurerm_subnet" "noida_subnet" {
    for_each = var.vms
    name = each.value.subnet_name
    virtual_network_name = each.value.virtual_network_name
    resource_group_name = each.value.resource_group_name
}

resource "azurerm_public_ip" "noida_pip" {
    for_each = var.vms
    name = each.value.pip_name
    resource_group_name = each.value.resource_group_name
    location = each.value.location
    allocation_method = "Static"
}

resource "azurerm_network_security_group" "noida_nsg" {
    for_each = var.vms
    name = "${each.value.name}-nsg"
    location = each.value.location
    resource_group_name = each.value.resource_group_name

    security_rule {
        name = "AllowSSH"
        priority = 100
        direction = "Inbound"
        access = "Allow"
        protocol = "Tcp"
        source_port_range = "*"
        destination_port_range = "22"
        source_address_prefix = "*"
        destination_address_prefix = "*"
    }
}

resource "azurerm_network_interface" "noida_nic" {
    for_each = var.vms
    name = each.value.nic_name
    location = each.value.location
    resource_group_name = each.value.resource_group_name

    ip_configuration {
        name = "internal"
        subnet_id = data.azurerm_subnet.noida_subnet[each.key].id
        private_ip_address_allocation = "Dynamic"
        public_ip_address_id = azurerm_public_ip.noida_pip[each.key].id
    }
}

resource "azurerm_network_interface_security_group_association" "noida_nic_nsg" {
    for_each = var.vms
    network_interface_id = azurerm_network_interface.noida_nic[each.key].id
    network_security_group_id = azurerm_network_security_group.noida_nsg[each.key].id
}

resource "azurerm_linux_virtual_machine" "noida_vm" {
    for_each = var.vms
    name = each.value.name
    resource_group_name = each.value.resource_group_name
    location = each.value.location
    size = each.value.size
    admin_username = each.value.admin_username
    admin_password = each.value.admin_password
    disable_password_authentication = false
    network_interface_ids = [
        azurerm_network_interface.noida_nic[each.key].id,
    ]

    os_disk {
        caching = each.value.caching
        storage_account_type = each.value.storage_account_type
    }

    source_image_reference {
        publisher = each.value.publisher
        offer = each.value.offer
        sku = each.value.sku
        version = each.value.version
    }
}
