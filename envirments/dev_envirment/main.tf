module "rg" {
    source = "../../module/azurerm_resource_group"
    rgs    = var.rgs
}

module "vnet" {
    source     = "../../module/azurerm_virtual_network"
    vnets      = var.vnets
    depends_on = [module.rg]
}

module "subnet" {
    source     = "../../module/azurerm_subnet"
    subnets    = var.subnets
    depends_on = [module.vnet]
}

module "vm" {
    source     = "../../module/azurerm_virtul_machine"
    vms        = var.vms
    depends_on = [module.subnet]
}
