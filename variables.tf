variable "location" {
  type        = string
  description = "Azure region for deployment"
}

variable "ssh_public_key_path" {
  type        = string
  description = "Path to the local SSH public key"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the Azure Resource Group"
}

variable "vm_name" {
  type        = string
  description = "Name of the virtual machine"
}

variable "admin_username" {
  type        = string
  description = "Admin username for the VM"
}

variable "image_reference" {
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  description = "OS Image configuration for the VM"
}

variable "enable_public_ip" {
  type        = bool
  description = "Variable to enable/disable the Public IP"
}

variable "vnet_name" {
  type        = string
  description = "Name of the Virtual Network"
}

variable "subnet_name" {
  type        = string
  description = "Name of the Subnet inside VNet"
}

variable "nsg_name" {
  type        = string
  description = "Name of the Network Security Group"
}

variable "allowed_ports" {
  type        = list(string)
  description = "List of inbound ports to open for the environment"
}

