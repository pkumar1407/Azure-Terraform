#-------------------------------------------------------------
#VPN Tunnel Module Outputs
#Values passed back to root main.tf
#Used for notification email and documentation purposes
#-------------------------------------------------------------

output "psk" {
  description = "Auto generated Pre-Shared Key - must be shared with customer for firewall configuration"
  value       = random_password.psk.result
  sensitive   = true
}

output "lng_name" {
  description = "Name of the Local Network Gateway"
  value       = azurerm_local_network_gateway.lng.name
}

output "connection_name" {
  description = "Name of the VPN Connection resource"
  value       = azurerm_virtual_network_gateway_connection.connection.name
}

output "customer_public_ip" {
  description = "Customer public IP configured in the LNG"
  value       = var.customer_public_ip
}

output "customer_cidrs" {
  description = "Customer CIDR Ranges configured in the LNG"
  value       = var.customer_cidrs
}

