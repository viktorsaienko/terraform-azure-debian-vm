output "ssh_connection_string" {
  value = var.enable_public_ip ? (
    "ssh ${var.admin_username}@${module.debian_docker_node.public_ip}"
  ) : "Public IP is disabled. Connect via VPN or Serial Console using Private IP."
}

