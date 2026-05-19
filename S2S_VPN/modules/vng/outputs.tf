#-------------------------------------------------------------
# VNG Module Outputs
#Values passed back to root main.tf
#-------------------------------------------------------------

output "vng_id" {
  description = "VNG resource ID - needed by vpn-tunnel module to create VPN connection"
  value       = local.vng_id

}

output "vng_name" {
  description = "Name of the virtual network gateway"
  value       = var.vng_name
}

output "public_ip_address" {
  description = "Public IP address of the VPN Gateway - needed for customer to configure their end of the VPN tunnel"
  value       = local.public_ip_address
}

output "public_ip_name" {
  description = "Name of the Public IP resource"
  value       = var.public_ip_name
}
