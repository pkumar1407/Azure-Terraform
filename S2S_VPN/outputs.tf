#-------------------------------------------------------------
# ROOT OUTPUTS
# Printed after terraform apply
# Used by notification email and documentation purposes
#-------------------------------------------------------------

#-------------------------------------------------------------
#Networking Module Outputs
#-------------------------------------------------------------

output "resource_group_name" {
  description = "Name of the resource group"
  value       = module.networking.resource_group_name
}

output "location" {
  description = "Azure region where resources are deployed"
  value       = module.networking.location
}

output "vnet_name" {
  description = "Name of the virtual network"
  value       = module.networking.vnet_name
}

#-------------------------------------------------------------
#VNG Module Outputs
#-------------------------------------------------------------

output "vng_name" {
  description = "Name of the virtual network gateway"
  value       = module.vng.vng_name
}
output "public_ip_address" {
  description = "Public IP address of the VPN Gateway - needed for customer to configure their end of the VPN tunnel"
  value       = module.vng.public_ip_address
}

#-------------------------------------------------------------
#VPN Tunnel Module Outputs
#-------------------------------------------------------------
#Single output showing all tunnel details
output "tunnel_details" {
  description = "Map of all VPN tunnels with details - PSK, LNG name, Connection name, Customer public IP and CIDRs"
  sensitive   = true
  value = {
    for key, tunnel in module.vpn_tunnel : key => {
      lng_name           = tunnel.lng_name
      connection_name    = tunnel.connection_name
      customer_public_ip = tunnel.customer_public_ip
      customer_cidrs     = tunnel.customer_cidrs
      psk                = tunnel.psk
    }
  }
}
