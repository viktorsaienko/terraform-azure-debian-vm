output "public_ip" {
  value       = var.enable_public_ip ? azurerm_linux_virtual_machine.vm.public_ip_address : null
  description = "The public IP address of the VM (if enabled)"
}

