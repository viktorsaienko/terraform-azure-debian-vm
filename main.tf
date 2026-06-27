resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

module "debian_docker_network" {
  source              = "./modules/network"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  vnet_name           = var.vnet_name
  subnet_name         = var.subnet_name
  nsg_name            = var.nsg_name

  allowed_inbound_ports = var.allowed_ports
}

module "debian_docker_node" {
  source              = "./modules/compute"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  subnet_id           = module.debian_docker_network.subnet_id

  vm_name         = var.vm_name
  admin_username  = var.admin_username
  ssh_public_key  = file(var.ssh_public_key_path)
  image_reference = var.image_reference

  enable_public_ip = var.enable_public_ip

  custom_data = filebase64("${path.module}/custom_script.sh")
}

