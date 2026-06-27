variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "subnet_id" {
  type        = string
  description = "Target Subnet ID where the VM NIC will be placed"
}

variable "vm_name" {
  type        = string
  description = "Name of the virtual machine and related resources"
}

variable "vm_size" {
  type        = string
  default     = "Standard_B1s"
  description = "Azure VM size SKU"
}

variable "admin_username" {
  type        = string
  default     = "debian"
  description = "Username for SSH access"
}

variable "ssh_public_key" {
  type        = string
  description = "SSH public key content"
}

variable "disk_size_gb" {
  type        = number
  default     = 30
  description = "OS disk size in GB"
}

variable "storage_account_type" {
  type        = string
  default     = "Standard_LRS"
  description = "Storage account type for OS disk (Standard_LRS, Premium_LRS, etc.)"
}

variable "custom_data" {
  type        = string
  default     = null
  description = "Base64 encoded script for VM initialization (cloud-init)"
}

variable "image_reference" {
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  description = "Source image reference for the virtual machine"
}

variable "enable_public_ip" {
  type        = bool
  default     = true
  description = "Specify if the VM should have a public IP address"
}

